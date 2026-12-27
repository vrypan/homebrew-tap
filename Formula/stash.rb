class Stash < Formula
  desc "A local store for pipeline output and ad hoc file snapshots."
  homepage "https://github.com/vrypan/stash"
  version "0.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vrypan/stash/releases/download/v0.12.0/stash-aarch64-macos.tar.xz"
      sha256 "d5d52c981fb7c5c2b6a5940f069272265823307465ee718f0e481fc43d9be2ac"
    end
    on_intel do
      url "https://github.com/vrypan/stash/releases/download/v0.12.0/stash-x86_64-macos.tar.xz"
      sha256 "e29e35d7325f8dad4c1960626d2ec1860a69bf18185dff3653fdd0f19c433e07"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vrypan/stash/releases/download/v0.12.0/stash-aarch64-linux-gnu.tar.xz"
      sha256 "0987f99efca95019181edcb7e6b8fc79a3818f1ca94281d2210eac89972072d2"
    end
    on_intel do
      url "https://github.com/vrypan/stash/releases/download/v0.12.0/stash-x86_64-linux-gnu.tar.xz"
      sha256 "2440085fff346f5571a05513e759f1868c4b04b19544cb3e2b522cc303fd1f61"
    end
  end

  def install
    if which("stash")
      installed = Utils.safe_popen_read("stash", "--version").strip
      version_text =
        if installed =~ /\Astash (\S+)\z/
          Regexp.last_match(1)
        elsif installed =~ /\A\d+\.\d+\.\d+(?:[-+][^\s]+)?\z/
          installed
        end

      if version_text
        existing_version = Version.new(version_text)
        if existing_version < Version.new("0.5.0")
          odie <<~EOS
            stash #{existing_version} is installed.
            Automatic upgrade from versions older than 0.5.0 is not supported.
            Visit https://github.com/vrypan/stash for more info.
            To force the upgrade: brew uninstall stash first, then install again.
          EOS
        end
      end
    end

    bin.install "stash"
    bin.install "stash-completion"
    bin.install "stash-bookmark"
    pkgshare.install "scripts" if Dir.exist?("scripts")
    (bash_completion/"stash").write Utils.safe_popen_read(bin/"stash-completion", "bash")
    (zsh_completion/"_stash").write Utils.safe_popen_read(bin/"stash-completion", "zsh")
    (fish_completion/"stash.fish").write Utils.safe_popen_read(bin/"stash-completion", "fish")
  end

  test do
    system "#{bin}/stash", "--version"
  end
end

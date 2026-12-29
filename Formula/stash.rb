class Stash < Formula
  desc "A local store for pipeline output and ad hoc file snapshots."
  homepage "https://github.com/vrypan/stash"
  version "0.13.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vrypan/stash/releases/download/v0.13.0/stash-aarch64-macos.tar.xz"
      sha256 "d4626d093c6e25fa4501b75395c72625ab0e34859069f37e4c3f86d61f1722ab"
    end
    on_intel do
      url "https://github.com/vrypan/stash/releases/download/v0.13.0/stash-x86_64-macos.tar.xz"
      sha256 "5dfc2df4268a9d444bbe4521ed06bf16187beb1382b26153b979916e3b54a113"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vrypan/stash/releases/download/v0.13.0/stash-aarch64-linux-gnu.tar.xz"
      sha256 "2fb279b30fc7316d64513a229a5a5bd4d9ab8bf4d3f6a8e5571bf162586c3142"
    end
    on_intel do
      url "https://github.com/vrypan/stash/releases/download/v0.13.0/stash-x86_64-linux-gnu.tar.xz"
      sha256 "d8835e37d895235bdb03f690fa33974bc7f4af27392cad9a8f0cfe6b30a5ad14"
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

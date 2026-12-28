class Stash < Formula
  desc "A local store for pipeline output and ad hoc file snapshots."
  homepage "https://github.com/vrypan/stash"
  version "0.12.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vrypan/stash/releases/download/v0.12.1/stash-aarch64-macos.tar.xz"
      sha256 "3b41244d05eac5be9d5ae63819cd91999f1803002fcbdfc350b86be51f6fa4db"
    end
    on_intel do
      url "https://github.com/vrypan/stash/releases/download/v0.12.1/stash-x86_64-macos.tar.xz"
      sha256 "06a4c8fa9eb5fd9f27e8155cf5c662c84a8fba95cdb98123b694f1d1d54ef24d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vrypan/stash/releases/download/v0.12.1/stash-aarch64-linux-gnu.tar.xz"
      sha256 "b9ebcce0063174a13b3dfb201f2e5f3aa67d72d82ff711426430035ed2033f61"
    end
    on_intel do
      url "https://github.com/vrypan/stash/releases/download/v0.12.1/stash-x86_64-linux-gnu.tar.xz"
      sha256 "7b62a89d790f008930f6d8a574ce576cdc43a52c292e0c329871418d474876c7"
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
    bin.install "stash-context-tui"
    pkgshare.install "scripts" if Dir.exist?("scripts")
    (bash_completion/"stash").write Utils.safe_popen_read(bin/"stash-completion", "bash")
    (zsh_completion/"_stash").write Utils.safe_popen_read(bin/"stash-completion", "zsh")
    (fish_completion/"stash.fish").write Utils.safe_popen_read(bin/"stash-completion", "fish")
  end

  test do
    system "#{bin}/stash", "--version"
  end
end

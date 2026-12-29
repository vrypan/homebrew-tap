class StashContext < Formula
  desc "Agent-agnostic skill, helper scripts, and TUI for parking conversation context in stash."
  homepage "https://github.com/vrypan/stash-context"
  version "0.1.0"
  license "MIT"

  depends_on "vrypan/tap/stash"
  depends_on "jq"

  on_macos do
    on_arm do
      url "https://github.com/vrypan/stash-context/releases/download/v0.1.0/stash-context-aarch64-macos.tar.xz"
      sha256 "eec7d7c1c7765e5830eef0837e46ca5a584d3855c5091bc4115d54722aa3701d"
    end
    on_intel do
      url "https://github.com/vrypan/stash-context/releases/download/v0.1.0/stash-context-x86_64-macos.tar.xz"
      sha256 "71b1b3fed99872429e916bf5c600d45ca1c57810361ce4a1eb7c1c585f2e45d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vrypan/stash-context/releases/download/v0.1.0/stash-context-aarch64-linux-gnu.tar.xz"
      sha256 "18e9308dfc345d03b99954d025ee1fbfd72981f22149d1e82a29d51fa41555fa"
    end
    on_intel do
      url "https://github.com/vrypan/stash-context/releases/download/v0.1.0/stash-context-x86_64-linux-gnu.tar.xz"
      sha256 "cc32aa291009951362e73338b4490d408dc0fd54eb916d698e9eae49c792b8ab"
    end
  end

  def install
    bin.install "stash-context-tui"
    bin.install "stash-ctx"
    bin.install "stash-transcript"
    pkgshare.install "SKILL.md", "INSTALL.md"
  end

  def caveats
    <<~EOS
      stash-context-tui, stash-ctx, and stash-transcript are installed on your PATH.
      To wire up the skill (and optional pre-compaction hook) in your coding agent, paste:

        Read #{opt_pkgshare}/INSTALL.md and install stash-context for this harness.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stash-context-tui --version")
    ENV["STASH_AGENTS_DIR"] = testpath.to_s
    pipe_output("#{bin}/stash-ctx push --pocket test-proj -a kind=context -a name=brew-test", "hello\n")
    assert_match "brew-test", shell_output("#{bin}/stash-ctx ls --pocket test-proj -a ++name")
  end
end

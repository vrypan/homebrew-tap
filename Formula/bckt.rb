class Bckt < Formula
  desc "bckt is an opinionated but flexible static site generator for blogs"
  homepage "https://github.com/vrypan/bckt"
  version "0.8.3"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/vrypan/bckt/releases/download/v0.8.3/bckt-aarch64-apple-darwin.tar.xz"
    sha256 "48b87f81ec1f6d6983a72054d18a2c0abe0333552c32bd5a9a55072203a939b7"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/vrypan/bckt/releases/download/v0.8.3/bckt-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "5648aeda7ba55bc637ee7d30d37b687a0aa589447f2ba1efd684a2db6e01de7e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vrypan/bckt/releases/download/v0.8.3/bckt-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "3967ade1595dba50586da4da4cf5ec870715f94af752ce1b08e5caf008f9ff2b"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "bckt", "bckt-new"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "bckt", "bckt-new"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "bckt", "bckt-new"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end

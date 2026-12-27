class BitrouterBro < Formula
  desc "Local headless agent harness for the BitRouter gateway"
  homepage "https://github.com/bitrouter/bitrouter"
  version "1.0.0-beta.7"
  license "Apache-2.0"
  depends_on "bitrouter/tap/bitrouter"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/bitrouter/bitrouter/releases/download/v1.0.0-beta.7/bitrouter-bro-aarch64-apple-darwin.tar.xz"
    sha256 "8bf60837ec6efaa899231dcfc6b3f20082fc6d3655c80809555469b76db2a57f"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/bitrouter/bitrouter/releases/download/v1.0.0-beta.7/bitrouter-bro-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f183bae747da7aa3b010e1611f00045a5af2267c945090f90f7b1fc843a6bafb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bitrouter/bitrouter/releases/download/v1.0.0-beta.7/bitrouter-bro-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a59f73695465663583505f005f384a3270ad19b722ab08e6ab5b9708bc7ccc06"
    end
  end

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
      bin.install "bro"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "bro"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "bro"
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

class BitrouterBro < Formula
  desc "Local headless agent harness for the BitRouter gateway"
  homepage "https://github.com/bitrouter/bitrouter"
  version "1.0.0-beta.4"
  license "Apache-2.0"
  depends_on "bitrouter/tap/bitrouter"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/bitrouter/bitrouter/releases/download/v1.0.0-beta.4/bitrouter-bro-aarch64-apple-darwin.tar.xz"
    sha256 "26e2823281a3f416342301517ddfe1e31636d579b729fdfd84eb366226a63a35"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/bitrouter/bitrouter/releases/download/v1.0.0-beta.4/bitrouter-bro-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "a81f657875621ef1d935a7f8cca0c41b9ec5c3ae1f9239770b18d0e6eceaffa3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bitrouter/bitrouter/releases/download/v1.0.0-beta.4/bitrouter-bro-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "37e67d6883edc84aa8c0ab8926984e71fab7f0ba91f804574f06d1a2d2fe688d"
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

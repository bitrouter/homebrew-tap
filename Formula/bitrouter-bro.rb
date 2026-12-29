class BitrouterBro < Formula
  desc "Local headless agent harness for the BitRouter gateway"
  homepage "https://github.com/bitrouter/bitrouter"
  version "1.0.0-beta.8"
  license "Apache-2.0"
  depends_on "bitrouter/tap/bitrouter"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/bitrouter/bitrouter/releases/download/v1.0.0-beta.8/bitrouter-bro-aarch64-apple-darwin.tar.xz"
    sha256 "2da5685a861f1d266aadca08a6eeec9595855c53c3b0ad4f5da21f618ef48211"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/bitrouter/bitrouter/releases/download/v1.0.0-beta.8/bitrouter-bro-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "93b37f7639aca2296a0a830d65c2eca1291ca5822e40f0e6b25dee323d6bde57"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bitrouter/bitrouter/releases/download/v1.0.0-beta.8/bitrouter-bro-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "37e59e3b67e1da3625d739321925f6c9a3435d3a85711a96806cdb1291eb16b7"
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

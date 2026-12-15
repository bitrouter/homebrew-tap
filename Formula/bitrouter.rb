class Bitrouter < Formula
  desc "BitRouter model gateway, routing service and operator CLI"
  homepage "https://github.com/bitrouter/bitrouter"
  version "1.0.0-beta.4"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/bitrouter/bitrouter/releases/download/v1.0.0-beta.4/bitrouter-aarch64-apple-darwin.tar.xz"
    sha256 "8c57dbd2419979832980d9738f43e73be3855fb6b3128ba8f6085807e4679382"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/bitrouter/bitrouter/releases/download/v1.0.0-beta.4/bitrouter-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "103fbc0d94091406d3b72e9f6b444746326787796bd91225ad6da2b695edb9db"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bitrouter/bitrouter/releases/download/v1.0.0-beta.4/bitrouter-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "35b090d3067f76c8f5e4c18a1ed076e6758e51fd5a356ebf5e6ec581a751c9b9"
    end
  end
  license "Apache-2.0"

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
      bin.install "bitrouter"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "bitrouter"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "bitrouter"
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

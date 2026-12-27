class Bitrouter < Formula
  desc "BitRouter model gateway, routing service and operator CLI"
  homepage "https://github.com/bitrouter/bitrouter"
  version "1.0.0-beta.7"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/bitrouter/bitrouter/releases/download/v1.0.0-beta.7/bitrouter-aarch64-apple-darwin.tar.xz"
    sha256 "c20a3c76419cc1e32ca3c3391ebfa7e0d1a8b29d0902d7c2e1390b7b369c07be"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/bitrouter/bitrouter/releases/download/v1.0.0-beta.7/bitrouter-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "37199d660d01303f1aee6176364cc6f49a0b5f20daa965d1aa579a7d19774f0e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bitrouter/bitrouter/releases/download/v1.0.0-beta.7/bitrouter-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0b6c92efe6703bd3ae61b8492affff06fd588d494eaea464383490954408033c"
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

class Bitrouter < Formula
  desc "BitRouter model gateway, routing service and operator CLI"
  homepage "https://github.com/bitrouter/bitrouter"
  version "1.0.0-beta.8"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/bitrouter/bitrouter/releases/download/v1.0.0-beta.8/bitrouter-aarch64-apple-darwin.tar.xz"
    sha256 "54542f925b5050fc6033896465c99215919e13095c515020c24fb01fc1df0a26"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/bitrouter/bitrouter/releases/download/v1.0.0-beta.8/bitrouter-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "1c9a7566970c94715bba37ddde2b8e236caf8adf567bd5956c9ca5741d39e6ea"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bitrouter/bitrouter/releases/download/v1.0.0-beta.8/bitrouter-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f0b1365b9dba60ec2f324a27bf079f07427c248d091781f3c5ecb75fea053bc0"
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

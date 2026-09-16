class Bitrouter < Formula
  desc "BitRouter: an LLM API router. CLI + assembly library."
  homepage "https://github.com/bitrouter/bitrouter"
  version "1.0.0-alpha.31"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/bitrouter/bitrouter/releases/download/v1.0.0-alpha.31/bitrouter-aarch64-apple-darwin.tar.xz"
      sha256 "81b9a3513a070acb530ed84cc034abb3abd7e0f5cb773d0807be1aabd9d40e84"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bitrouter/bitrouter/releases/download/v1.0.0-alpha.31/bitrouter-x86_64-apple-darwin.tar.xz"
      sha256 "b8a61442c641b64737e598a017c6c7247aa8eb7941b6e34ca8b55f5ac52f2c60"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/bitrouter/bitrouter/releases/download/v1.0.0-alpha.31/bitrouter-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "a9a7768aaeb299039a4da698a5cea1e40a67aea331361d0cd58f0c6cec07de8a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bitrouter/bitrouter/releases/download/v1.0.0-alpha.31/bitrouter-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a5d416d237832e4b4fcd510006cc6715f317790e756186fc1e5bf6b8e389c2e2"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":              {
      bro: [
        "bitrouter",
      ],
    },
    "aarch64-unknown-linux-gnu":         {
      bro: [
        "bitrouter",
      ],
    },
    "x86_64-apple-darwin":               {
      bro: [
        "bitrouter",
      ],
    },
    "x86_64-pc-windows-gnu":             {
      "bro.exe": [
        "bitrouter.exe",
      ],
    },
    "x86_64-unknown-linux-gnu":          {
      bro: [
        "bitrouter",
      ],
    },
    "x86_64-unknown-linux-musl-dynamic": {
      bro: [
        "bitrouter",
      ],
    },
    "x86_64-unknown-linux-musl-static":  {
      bro: [
        "bitrouter",
      ],
    },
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
    if OS.mac? && Hardware::CPU.intel?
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

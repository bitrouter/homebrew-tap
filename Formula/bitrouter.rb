class Bitrouter < Formula
  desc "BitRouter: an LLM API router. CLI + assembly library."
  homepage "https://github.com/bitrouter/bitrouter"
  version "1.0.0-alpha.32"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/bitrouter/bitrouter/releases/download/v1.0.0-alpha.32/bitrouter-aarch64-apple-darwin.tar.xz"
      sha256 "95527d90ce1c82a4b54391919282279f80b6f3fc4e163a7d8b287f13dd13e48c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bitrouter/bitrouter/releases/download/v1.0.0-alpha.32/bitrouter-x86_64-apple-darwin.tar.xz"
      sha256 "b858786838a7f051b3faf0ffcf6c271d154a8ee6207e5fb273da867a0216dbd4"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/bitrouter/bitrouter/releases/download/v1.0.0-alpha.32/bitrouter-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "19489219aa768ed7f12132723e7aac4f466f4dd3b882a3d389b7deebc463ee80"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bitrouter/bitrouter/releases/download/v1.0.0-alpha.32/bitrouter-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "fca2c7d2e7cfaefc22ce72c0bec9f35b98013cb98b228d7a59e930ba8282f9c5"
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

class Bitrouter < Formula
  desc "BitRouter: an LLM API router. CLI + assembly library."
  homepage "https://github.com/bitrouter/bitrouter"
  version "1.0.0-alpha.33"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/bitrouter/bitrouter/releases/download/v1.0.0-alpha.33/bitrouter-aarch64-apple-darwin.tar.xz"
      sha256 "1e1b0de53c3181f8fcfd2395d0a2ea4fb5a5866531f6a951289f65d1e69be65f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bitrouter/bitrouter/releases/download/v1.0.0-alpha.33/bitrouter-x86_64-apple-darwin.tar.xz"
      sha256 "1d49d1a9329998de42fd274e8937ed43f2cb329885f67710c552994b1e6cdf23"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/bitrouter/bitrouter/releases/download/v1.0.0-alpha.33/bitrouter-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "5804bca8ca56ce72de3ea84c6cc9052c5b7be872c49e0f1dbac28c0fd4e7b926"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bitrouter/bitrouter/releases/download/v1.0.0-alpha.33/bitrouter-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c4e4772f37cdf98ece59899c10dfa0fdcf4d3272b2b948823d61c5af1b8185b0"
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

class BitrouterBro < Formula
  desc "Local headless agent harness for the BitRouter gateway"
  homepage "https://github.com/bitrouter/bitrouter"
  version "1.0.0-beta.9"
  license "Apache-2.0"
  depends_on "bitrouter/tap/bitrouter"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/bitrouter/bitrouter/releases/download/v1.0.0-beta.9/bitrouter-bro-aarch64-apple-darwin.tar.xz"
    sha256 "8411858a543e88b82cb3ec628bbbf152db09c6441950203c1b8b145681e4f912"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/bitrouter/bitrouter/releases/download/v1.0.0-beta.9/bitrouter-bro-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "55f267b744e2c050ba1f4194598bc0273c1fe0dec2a61af0c411ed6efcb12b33"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bitrouter/bitrouter/releases/download/v1.0.0-beta.9/bitrouter-bro-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "802e14daddf78e7f4935cc46601a1a4b55c9dde2979f2d8170497e1062ddd2f2"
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

class Conecti < Formula
  desc "The Conecti command line: send a message, list what you can reach, from a terminal or a pipeline."
  homepage "https://github.com/sinova-dev/conecti-cli"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/sinova-dev/conecti-cli/releases/download/v0.1.0/conecti-aarch64-apple-darwin.tar.xz"
      sha256 "18f6e59ef263eb1ebe4a0365ddf01f97853e15e491ca90b2f49c81522f2630ae"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sinova-dev/conecti-cli/releases/download/v0.1.0/conecti-x86_64-apple-darwin.tar.xz"
      sha256 "263a96450a0e07390039fa2e9fcc8fecd344796978dea47a81575bb58243d82a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/sinova-dev/conecti-cli/releases/download/v0.1.0/conecti-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "564735ef639ec5db1b2b8dad0e7f10bf69a796c39d8036c00bb58f845a014f76"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sinova-dev/conecti-cli/releases/download/v0.1.0/conecti-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "384e1fa750c55b1d66ec85a5b93948f62ff18d77386a8b8cd65bcc190b2c83b3"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-pc-windows-gnu":              {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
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
      bin.install "conecti"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "conecti"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "conecti"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "conecti"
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

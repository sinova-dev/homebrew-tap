class Conecti < Formula
  desc "The Conecti command line: send a message, list what you can reach, from a terminal or a pipeline."
  homepage "https://github.com/sinova-dev/conecti-cli"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/sinova-dev/conecti-cli/releases/download/v0.1.1/conecti-aarch64-apple-darwin.tar.xz"
      sha256 "85c1254969fbea2603817f12cf81e9b7bedc10696c51f6ddc3497c09fba02e5e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sinova-dev/conecti-cli/releases/download/v0.1.1/conecti-x86_64-apple-darwin.tar.xz"
      sha256 "07fb4efb813bbf058b816d74d3c155ef5d1625f2dc495c7558f7a67e76cc7c1e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/sinova-dev/conecti-cli/releases/download/v0.1.1/conecti-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8b8da617b13a8d8ef1666fe5033486d19ce048581fa36ab894a2e3e330009b4d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sinova-dev/conecti-cli/releases/download/v0.1.1/conecti-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0ce72abc0da0eb9115a033d7d88838edba7c372375afeb492f41b1d3f62e9e7e"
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

class Duit < Formula
  desc "A disk usage analyzer with a terminal interface, compatible with ncdu"
  homepage "https://github.com/Kosaaaaa/duit"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Kosaaaaa/duit/releases/download/v0.2.0/duit-aarch64-apple-darwin.tar.gz"
      sha256 "c0035bda834462b92a55f94cb818ab5d6425bdff471d84be85b5693a7c4d519e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Kosaaaaa/duit/releases/download/v0.2.0/duit-x86_64-apple-darwin.tar.gz"
      sha256 "d80e65d5a8ac76956952cb6784e0b75a6b5f11199140611e2932d72ae97b0e0e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Kosaaaaa/duit/releases/download/v0.2.0/duit-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cc55a67d7a6d5b82adcfe6cdb14c14ed4b734393528bdc0ba2119c2c72eb41f5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Kosaaaaa/duit/releases/download/v0.2.0/duit-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f63002b52fc63f44ea390dcddcc3129c1376bc94f55d0c794ad3351fd12dfcb8"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static": {},
    "x86_64-apple-darwin": {},
    "x86_64-unknown-linux-gnu": {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static": {}
  }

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
      bin.install "duit"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "duit"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "duit"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "duit"
    end

    man1.install "duit.1"
    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end

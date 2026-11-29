class Duit < Formula
  desc "A disk usage analyzer with a terminal interface, compatible with ncdu"
  homepage "https://github.com/Kosaaaaa/duit"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Kosaaaaa/duit/releases/download/v0.3.0/duit-aarch64-apple-darwin.tar.gz"
      sha256 "63b09dd6008d46a3f27f737a414b8d13e40f9d93c3423bb87d294c3560ea688f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Kosaaaaa/duit/releases/download/v0.3.0/duit-x86_64-apple-darwin.tar.gz"
      sha256 "521ca262bdcd18317df0506a2e479036c28bbc5e59ea706f38771e07b840c9c1"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Kosaaaaa/duit/releases/download/v0.3.0/duit-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7e6c6497b635d4bc8386af38847a79f2e404d163a8bfbba37dc36a8616cc6d3e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Kosaaaaa/duit/releases/download/v0.3.0/duit-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1786dc7060806905d9e63cc300d0022e923b480555da520e6590431322104b7d"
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

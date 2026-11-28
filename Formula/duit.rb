class Duit < Formula
  desc "A disk usage analyzer with a terminal interface, compatible with ncdu"
  homepage "https://github.com/Kosaaaaa/duit"
  version "0.1.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Kosaaaaa/duit/releases/download/v0.1.2/duit-aarch64-apple-darwin.tar.gz"
      sha256 "b4993e2389cb829e649880b4a559c3519710a5f7b4b4a68ed7f2bbea186a646c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Kosaaaaa/duit/releases/download/v0.1.2/duit-x86_64-apple-darwin.tar.gz"
      sha256 "d9be61e1df942eb6f3b4770b399d34d4a875d4b458a8fdfbc9c0a3cd49c228e4"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Kosaaaaa/duit/releases/download/v0.1.2/duit-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cc9b9097fe658a77cea5c7450fab9d0eb0dc0e843184e9981542ac6d0251f560"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Kosaaaaa/duit/releases/download/v0.1.2/duit-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3cf014046ae28f683c3de7228d80b42440f90c9a8698d7a7f601f5c4c814c8cf"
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

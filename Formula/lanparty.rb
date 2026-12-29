class Lanparty < Formula
  desc "LAN communication"
  homepage "https://crates.io/crates/lanparty"
  version "0.3.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/0x10sanju/lanparty/releases/download/v0.3.3/lanparty-aarch64-apple-darwin.tar.xz"
      sha256 "81e4cf0f86300ba8e00a1d0d4f9e3dad41fa03f6891a84bf9d7d30eee5a32bdc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/0x10sanju/lanparty/releases/download/v0.3.3/lanparty-x86_64-apple-darwin.tar.xz"
      sha256 "fbb6d0de0fa6fa7c1676dea534133a808d95d03bb7a729a76582123b46fb7a75"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/0x10sanju/lanparty/releases/download/v0.3.3/lanparty-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "da26cc18e1a9533c1980e37fdd0bdebed9e9667cb17c10f5696ffe468635a374"
    end
    if Hardware::CPU.intel?
      url "https://github.com/0x10sanju/lanparty/releases/download/v0.3.3/lanparty-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ae048de69f955cab83f059e0a5d9e8713abc31493917ff1cb9c9a15f85189c9f"
    end
  end
  license "GPL-3.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-pc-windows-gnu":    {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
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
      bin.install "lanparty"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "lanparty"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "lanparty"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "lanparty"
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

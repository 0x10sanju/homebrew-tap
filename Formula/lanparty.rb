class Lanparty < Formula
  desc "LAN communication"
  homepage "https://crates.io/crates/lanparty"
  version "0.3.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/0x10sanju/lanparty/releases/download/v0.3.2/lanparty-aarch64-apple-darwin.tar.xz"
      sha256 "0ea588ea9881031e4707a27767580f28f7387ffb40b3957e55bb3316bd88bbf2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/0x10sanju/lanparty/releases/download/v0.3.2/lanparty-x86_64-apple-darwin.tar.xz"
      sha256 "1151578462c6361673a52b580ed05ff7df18d60d5d5934c2302918a1124bf777"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/0x10sanju/lanparty/releases/download/v0.3.2/lanparty-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f1233aa4f4148b747fec3119a382d6c44facf3dfe70cb9c7e5c300790720c005"
    end
    if Hardware::CPU.intel?
      url "https://github.com/0x10sanju/lanparty/releases/download/v0.3.2/lanparty-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "7648c3771e01a7fef72438ec44499c3d784165726f063d53d8004a50d5b4fd4b"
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

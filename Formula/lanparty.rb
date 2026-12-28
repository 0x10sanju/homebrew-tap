class Lanparty < Formula
  desc "LAN communication"
  homepage "https://crates.io/crates/lanparty"
  version "0.3.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/0x10sanju/lanparty/releases/download/v0.3.1/lanparty-aarch64-apple-darwin.tar.xz"
      sha256 "528c9dee91410906f1da56bc73a998fad725df0e5c94a4e865b9684c5c48b3fb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/0x10sanju/lanparty/releases/download/v0.3.1/lanparty-x86_64-apple-darwin.tar.xz"
      sha256 "291477cfcfa3e78d6ae74b5bd995c31a3e2464eaf818fdd9cbaef8b0d1dd8d63"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/0x10sanju/lanparty/releases/download/v0.3.1/lanparty-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "135dd64db57c07ef11533ca1bcce32e35436b728233e0e25a8bd07cf02c3e916"
    end
    if Hardware::CPU.intel?
      url "https://github.com/0x10sanju/lanparty/releases/download/v0.3.1/lanparty-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "cef35216c1ce0b1938204fb9668aa16cfb4b7aae25b0fce367d38a4613b99e16"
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

class Lanparty < Formula
  desc "LAN communication"
  homepage "https://crates.io/crates/lanparty"
  version "0.3.4"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/0x10sanju/lanparty/releases/download/v0.3.4/lanparty-aarch64-apple-darwin.tar.xz"
      sha256 "bce64b2343a1f0f6bdd9437d69e5937fe4e8615b97881cdf1d7a5614bf1871d1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/0x10sanju/lanparty/releases/download/v0.3.4/lanparty-x86_64-apple-darwin.tar.xz"
      sha256 "ffb8a8036ab798569909ce37343b5618bea0dc2e3c9baeaca230d95f8f1a85c0"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/0x10sanju/lanparty/releases/download/v0.3.4/lanparty-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "1c92da4e55550a106f6f658081ada84291b2ca01c383455752faeb5375316800"
    end
    if Hardware::CPU.intel?
      url "https://github.com/0x10sanju/lanparty/releases/download/v0.3.4/lanparty-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "cb979ffa211d012ae24c0f8d93c67dc391e0ef69a1b9ad38189ff6e1b56ccd1b"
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

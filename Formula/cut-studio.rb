class CutStudio < Formula
  desc "Native Cut Studio CLI, Studio HTTP server, VS Code stage manager, and recording supervisor"
  homepage "https://cut-studio.vercel.app"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/wycats/cut-studio/releases/download/v0.4.0/cut-studio-aarch64-apple-darwin.tar.xz"
      sha256 "47cb99cd5d5ba62d14db041957726c90fb2791db976eaee45ee8282b15dc9445"
    end
    if Hardware::CPU.intel?
      url "https://github.com/wycats/cut-studio/releases/download/v0.4.0/cut-studio-x86_64-apple-darwin.tar.xz"
      sha256 "642cb5c3854dffb5cf9173c090aaadd9bb447fa7308163023f1d663d52e36010"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/wycats/cut-studio/releases/download/v0.4.0/cut-studio-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3b56719dbb8d0cfa93290bead3efc9e83defc688d115457100e9f4565e0dd8f8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/wycats/cut-studio/releases/download/v0.4.0/cut-studio-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9e6b4ed22961338b78f217d2b7777e7b9ae35ac59d1afc6add19b432ae158f31"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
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
      bin.install "cut-studio"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "cut-studio"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "cut-studio"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "cut-studio"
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

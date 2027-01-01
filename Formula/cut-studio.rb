class CutStudio < Formula
  desc "Native Cut Studio CLI, Studio HTTP server, VS Code stage manager, and recording supervisor"
  homepage "https://cut-studio.vercel.app"
  version "0.5.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/wycats/cut-studio/releases/download/v0.5.0/cut-studio-aarch64-apple-darwin.tar.xz"
      sha256 "f8658f424aa1d0eb41ba447f74c471a81a19c48de0a8c987d11d907d7c9334c7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/wycats/cut-studio/releases/download/v0.5.0/cut-studio-x86_64-apple-darwin.tar.xz"
      sha256 "d9bbc2f26f87e21369b79b9c46519fd7afa8f04437b8014e63584640e7f8e10d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/wycats/cut-studio/releases/download/v0.5.0/cut-studio-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d8a4b232356a26840ecc5e5eabc196f37a346392aa7b7913821f163e379a3204"
    end
    if Hardware::CPU.intel?
      url "https://github.com/wycats/cut-studio/releases/download/v0.5.0/cut-studio-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "7f09476ebac7be2fcea8035b131976a87544774130a3222c47128088ecc59cdd"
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

class CutStudio < Formula
  desc "Native Cut Studio CLI, Studio HTTP server, VS Code stage manager, and recording supervisor"
  homepage "https://cut-studio.vercel.app"
  version "0.4.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/wycats/cut-studio/releases/download/v0.4.1/cut-studio-aarch64-apple-darwin.tar.xz"
      sha256 "8bb23165a6a9575bd051fc527f59cfd878a9c20fea418a186d6032a28fb8262b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/wycats/cut-studio/releases/download/v0.4.1/cut-studio-x86_64-apple-darwin.tar.xz"
      sha256 "307ad0b7d1d356d04d5d6444ff1f0c24fc1f505058a5d3d5aaa3f3c9065e8159"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/wycats/cut-studio/releases/download/v0.4.1/cut-studio-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "31cc9b528aed27ba4363e2cd50e88946731de83f9640280cbf282b7550379c18"
    end
    if Hardware::CPU.intel?
      url "https://github.com/wycats/cut-studio/releases/download/v0.4.1/cut-studio-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f49e508f3718ce6440192cd74e2a3634cf2642ab4ab1c051d67ad596fa679563"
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

class SamekitCli < Formula
  desc "CLI-only SameKit sync engine for Linux and headless macOS environments"
  homepage "https://samekit.dev"
  version "0.3.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.3.4/samekit-aarch64-apple-darwin.tar.gz"
      sha256 "3a558adaba9d4393e6e6d56fe1bcf73c5de0bed93e277f52f7805250c114e4e8"
    else
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.3.4/samekit-x86_64-apple-darwin.tar.gz"
      sha256 "c4c4a6230c1bc5e9cea21eadb58e86d20843ba328816bf4c46c69065b88af835"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.3.4/samekit-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "54b4f86d6ace93f4a671529a8af93105828f8aece44b0c3225975469d4f3e069"
    else
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.3.4/samekit-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ebe1c22ca13eeeaaaa6ebb014cdecedf5ab010ac04e67136fcb26581bb118a5c"
    end
  end

  def install
    bin.install "samekit"
  end

  test do
    assert_match "samekit", shell_output("#{bin}/samekit --version")
  end
end

class SamekitCli < Formula
  desc "CLI-only SameKit sync engine for Linux and headless macOS environments"
  homepage "https://samekit.dev"
  version "0.3.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.3.2/samekit-aarch64-apple-darwin.tar.gz"
      sha256 "83fb936592d05a27089d31be4dcc394f6328db08837fa847c5266ac3845fc338"
    else
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.3.2/samekit-x86_64-apple-darwin.tar.gz"
      sha256 "5afb54c1b31e2e41dec4c49aacff62f4d32abfe60fb1328535a9f5435470243a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.3.2/samekit-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "114c98392dae72c683bc6660ca394cd87144ddabb39193d2e727b6f3eb3ebf72"
    else
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.3.2/samekit-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0f310cf64831e76ba7d989143ffed21fd72f92b3d3b6178e60ce01ae57fbc854"
    end
  end

  def install
    bin.install "samekit"
  end

  test do
    assert_match "samekit", shell_output("#{bin}/samekit --version")
  end
end

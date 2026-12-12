class SamekitCli < Formula
  desc "CLI-only SameKit sync engine for Linux and headless macOS environments"
  homepage "https://samekit.dev"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.2.0/samekit-aarch64-apple-darwin.tar.gz"
      sha256 "7ff72be274198498fa53040c0ae1faf0ec139da14114cb70cb4d29290a9e38e3"
    else
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.2.0/samekit-x86_64-apple-darwin.tar.gz"
      sha256 "81db000938fa42770c1c378d8483b8f3cedd261153e063b2b88c3381e659ac9a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.2.0/samekit-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "79aed2cb7d09d2dd27d5e7d018cc3d2d96f97bf91e13dc64b9cd38fd61f70bbf"
    else
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.2.0/samekit-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1b758d3f71ae1a9e5f548f3dec7fa67ae80efe310d8d788d5a3b27f3a7ac0fde"
    end
  end

  def install
    bin.install "samekit"
  end

  test do
    assert_match "samekit", shell_output("#{bin}/samekit --version")
  end
end

class SamekitCli < Formula
  desc "CLI-only SameKit sync engine for Linux and headless macOS environments"
  homepage "https://samekit.dev"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.3.0/samekit-aarch64-apple-darwin.tar.gz"
      sha256 "14a8aeaf57a11e79e4f20864f54d60df0bd50ba69af92e8d0d52c880c0856395"
    else
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.3.0/samekit-x86_64-apple-darwin.tar.gz"
      sha256 "d9019b25d75711a8b55fbc111257ecb4db8e075045ad2f24b3f3dd10c31bc2f5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.3.0/samekit-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bb65acce810158db405a52f39f91ce71f9e653de510ae89b9945013555be5ef6"
    else
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.3.0/samekit-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6123fd512316dc17262a9dcb8134adb3189c903b4d61d9a22f1a3cb4adf0b845"
    end
  end

  def install
    bin.install "samekit"
  end

  test do
    assert_match "samekit", shell_output("#{bin}/samekit --version")
  end
end

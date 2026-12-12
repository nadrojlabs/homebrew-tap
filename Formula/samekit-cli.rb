class SamekitCli < Formula
  desc "CLI-only SameKit sync engine for Linux and headless macOS environments"
  homepage "https://samekit.dev"
  version "0.2.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.2.3/samekit-aarch64-apple-darwin.tar.gz"
      sha256 "75587fadefff1849149bf713194463c7cf4440e038c8874fd713f12056b62da3"
    else
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.2.3/samekit-x86_64-apple-darwin.tar.gz"
      sha256 "f730fe52b0db8842f1b62f0168c46ae8038d18570a95ec19354283293bd60cf0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.2.3/samekit-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cccccf8541edd06f130467fe7cf77f1f313e383fa13e5577e7e2bd24a5f062e0"
    else
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.2.3/samekit-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a4a6d1116f5c60569a495e63588059e210ceee9f66cbb50e8f3e7ac7cebfaf30"
    end
  end

  def install
    bin.install "samekit"
  end

  test do
    assert_match "samekit", shell_output("#{bin}/samekit --version")
  end
end

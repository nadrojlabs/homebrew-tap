class SamekitCli < Formula
  desc "CLI-only SameKit sync engine for Linux and headless macOS environments"
  homepage "https://samekit.dev"
  version "0.3.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.3.3/samekit-aarch64-apple-darwin.tar.gz"
      sha256 "6e43c2365e4c9cab9f0650377094f55c6635e3fe0a74ba6572711984c36d1ee8"
    else
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.3.3/samekit-x86_64-apple-darwin.tar.gz"
      sha256 "e644b47e79673c75eef53ac1f04c9a1731d770fedb804adfba6f2338bb99db62"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.3.3/samekit-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c0b35a62e1397cd388e8932c2b3eb9b4d30b350a5187d06171a411642a605726"
    else
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.3.3/samekit-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "85560c3bae348c8e1fabb9ad9ae68d7ac89ac586a99d8600314a40de70e20d93"
    end
  end

  def install
    bin.install "samekit"
  end

  test do
    assert_match "samekit", shell_output("#{bin}/samekit --version")
  end
end

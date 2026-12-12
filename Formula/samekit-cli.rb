class SamekitCli < Formula
  desc "CLI-only SameKit sync engine for Linux and headless macOS environments"
  homepage "https://samekit.dev"
  version "0.2.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.2.2/samekit-aarch64-apple-darwin.tar.gz"
      sha256 "2e415dbd303e1a2cd51cd79ac45426aab58fc65289b8eb1cd62cd722938980d0"
    else
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.2.2/samekit-x86_64-apple-darwin.tar.gz"
      sha256 "e3d03c06816a0cb9aede8d7e9926d0f104a41ca7e7a245d317a5e632ba7f9393"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.2.2/samekit-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e00718debe05551d6ead647ae91cbccf8efa58f18854494399ab50e18cb05dd7"
    else
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.2.2/samekit-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "56e65aa1529e3e233af217d444151c01a6e774ed7bc5f7a614ddad937dad0843"
    end
  end

  def install
    bin.install "samekit"
  end

  test do
    assert_match "samekit", shell_output("#{bin}/samekit --version")
  end
end

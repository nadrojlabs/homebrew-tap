class SamekitCli < Formula
  desc "CLI-only SameKit sync engine for Linux and headless macOS environments"
  homepage "https://samekit.dev"
  version "0.1.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.1.3/samekit-aarch64-apple-darwin.tar.gz"
      sha256 "0afb798db8029f5db7bafa63aa1772fab6ec3a543a80bf028eb8ed7ebdb24919"
    else
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.1.3/samekit-x86_64-apple-darwin.tar.gz"
      sha256 "219ee736e7a7866ea49dd3aa53edaca94b411701ef3f1a017da0f51372aa345e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.1.3/samekit-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6c291e69c73f7d61503762a43de425c9c7f3d8b333133b3e859fb7157bd2ccf5"
    else
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.1.3/samekit-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7c3804d3fa82925dfebdcbc90246efe6f0bbb47d370e373c8e5e2fb6f9054c58"
    end
  end

  def install
    bin.install "samekit"
  end

  test do
    assert_match "samekit", shell_output("#{bin}/samekit --version")
  end
end

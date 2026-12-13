class SamekitCli < Formula
  desc "CLI-only SameKit sync engine for Linux and headless macOS environments"
  homepage "https://samekit.dev"
  version "0.3.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.3.1/samekit-aarch64-apple-darwin.tar.gz"
      sha256 "bc505195d0e0240c7629812bc27625aa3251568619062fdf9ed487f92fc3d5d8"
    else
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.3.1/samekit-x86_64-apple-darwin.tar.gz"
      sha256 "131b50ab5a6a89276666b63b9003c1ea4b0b824595faf50a87d94027b1e30a2f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.3.1/samekit-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8a0906eb2e232cc3e54de929ed96e5131fed2f29f8f5b6559ff1a03ec9e85261"
    else
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.3.1/samekit-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a28ac03ceea5287f34aed96fdf7c99e079cb3460adc77560c0995e6c8dd36497"
    end
  end

  def install
    bin.install "samekit"
  end

  test do
    assert_match "samekit", shell_output("#{bin}/samekit --version")
  end
end

class Samekit < Formula
  desc "Two-way sync for AI coding skills, global rules, and MCP servers across harnesses and machines"
  homepage "https://samekit.dev"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.1.0/samekit-aarch64-apple-darwin.tar.gz"
      sha256 "37c615936889d4cc112ddd173f28e0a9aa8c2e4008cebcda8bc2fd715a6098c3"
    else
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.1.0/samekit-x86_64-apple-darwin.tar.gz"
      sha256 "e4504c22a2d338efcef5ff6c9a1887d6b46e122e88ca2a58a5a7ec48a617821c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.1.0/samekit-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2116c503942b9659b4a76342896be67b9cbb135c77aae2ebdca9992a74bd53e3"
    else
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.1.0/samekit-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b564a2681a57f31d4cd887c87f13495aa9b9a4ea04f93d069eee7b601c542743"
    end
  end

  def install
    bin.install "samekit"
  end

  def caveats
    <<~EOS
      Quick start:
        samekit init --profiles shared,work --default-profile work   # on a work computer
        samekit init --profiles shared,personal --default-profile shared
        samekit connect

      To also install the 3.7 MB native macOS menu bar app:
        brew install --cask nadrojlabs/tap/samekit-app
    EOS
  end

  test do
    assert_match "samekit", shell_output("#{bin}/samekit --version")
  end
end

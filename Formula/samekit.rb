class Samekit < Formula
  desc "Two-way sync for AI coding skills, global rules, and MCP servers across harnesses and machines"
  homepage "https://samekit.dev"
  version "0.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.1.1/samekit-aarch64-apple-darwin.tar.gz"
      sha256 "31ec4a51f2163879791d2167cfa2e2bd38534848df3def9ec27ed08400699a55"
    else
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.1.1/samekit-x86_64-apple-darwin.tar.gz"
      sha256 "3ae0095a4d4c2b759bee8a4ea216706be22a130e98f3be6a04b0645cb3faa1f9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.1.1/samekit-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "96e5a58137eee3c1afe3afbc94cca466655a7ae23216e04d3471e4ab476333ba"
    else
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.1.1/samekit-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3b3b659634472543aa35899f47cf6ae9d3ad0b0972ddcc576030afe714eb8239"
    end
  end

  def install
    bin.install "samekit"
  end

  def caveats
    <<~EOS
      Quick start (auto-initializes on fresh computers):
        samekit connect

      To also install the 3.7 MB native macOS menu bar app:
        brew install --cask nadrojlabs/tap/samekit-app
    EOS
  end

  test do
    assert_match "samekit", shell_output("#{bin}/samekit --version")
  end
end

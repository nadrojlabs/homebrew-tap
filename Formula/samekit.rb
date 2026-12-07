class Samekit < Formula
  desc "Two-way sync for AI coding skills, global rules, and MCP servers across harnesses and machines"
  homepage "https://samekit.dev"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.1.0/samekit-aarch64-apple-darwin.tar.gz"
      sha256 "55d21d1c0873183746a486336e104954d5436dc3b0d2c283dfb00fcc39f732f5"
    else
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.1.0/samekit-x86_64-apple-darwin.tar.gz"
      sha256 "bd96d0635af8494486e1f265bfbac2fdd73303643295820c2ace63937469a15f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.1.0/samekit-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e710d4c18e5877e1ce15c62e9da037268ecf4c0a077706a1973b97149b741e69"
    else
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.1.0/samekit-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "25fa6fa97a9849ac7e8b9703d8a21de030f5a870c967e402185d739f6fe3aeb2"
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

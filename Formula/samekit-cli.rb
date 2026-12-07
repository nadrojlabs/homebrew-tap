class SamekitCli < Formula
  desc "CLI-only SameKit sync engine for Linux and headless macOS environments"
  homepage "https://samekit.dev"
  version "0.1.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.1.4/samekit-aarch64-apple-darwin.tar.gz"
      sha256 "7a1627fcdfd13a7214726579a5816d20f78aae22b8767846134d4bce180715cb"
    else
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.1.4/samekit-x86_64-apple-darwin.tar.gz"
      sha256 "1527984cb84572f78fd20bb652b4114526688e1278a3cf85987de85d8cdea3c3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.1.4/samekit-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b810d863302c56e0e48ada420342b53568b9312e98ec25a1cff3df784a80d3e2"
    else
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.1.4/samekit-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "68aad388aef5e4eb2c1fb27e193b747c2fb6b5894af907864402698ea567fedb"
    end
  end

  def install
    bin.install "samekit"
  end

  test do
    assert_match "samekit", shell_output("#{bin}/samekit --version")
  end
end

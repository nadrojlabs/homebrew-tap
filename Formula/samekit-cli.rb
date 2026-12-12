class SamekitCli < Formula
  desc "CLI-only SameKit sync engine for Linux and headless macOS environments"
  homepage "https://samekit.dev"
  version "0.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.2.1/samekit-aarch64-apple-darwin.tar.gz"
      sha256 "4ceaf730bdad0c0a7790f4bf6bcc366d20805c47bef473573c22e1d81b14f8e1"
    else
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.2.1/samekit-x86_64-apple-darwin.tar.gz"
      sha256 "38526246dedc3ffdff79916a3b614d9e2bd8a3ea3352004ce157f58b0417b523"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.2.1/samekit-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2a5cad2736bf7b420b3def1d39e22b13ab1d962fb0963d61e9327a7c0fed10ab"
    else
      url "https://github.com/nadrojlabs/samekit/releases/download/v0.2.1/samekit-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5681490474ea504b7941935e5d9489bf5448bf4a7080a26d9fd46eb2ffd105af"
    end
  end

  def install
    bin.install "samekit"
  end

  test do
    assert_match "samekit", shell_output("#{bin}/samekit --version")
  end
end

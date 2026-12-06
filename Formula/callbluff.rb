class Callbluff < Formula
  desc "Deterministic anti-cheat in Rust for AI coding agents"
  homepage "https://callbluff.dev"
  version "0.1.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jmeyerowitz/callbluff/releases/download/v0.1.6/callbluff-aarch64-apple-darwin.tar.gz"
      sha256 "fa4c86664a468195678a3430184ee591383cbb244002adeb14bf3f7ac438eadb"
    else
      url "https://github.com/jmeyerowitz/callbluff/releases/download/v0.1.6/callbluff-x86_64-apple-darwin.tar.gz"
      sha256 "f2058126d4bc6db5bec1a5e225df58f654bdd4be1a9d4bcdf9b30a39510aeb64"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jmeyerowitz/callbluff/releases/download/v0.1.6/callbluff-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8d4f2f78498c0ac7f183e414b5288447abe5023aaa734d0d358131fa3a6a5164"
    else
      url "https://github.com/jmeyerowitz/callbluff/releases/download/v0.1.6/callbluff-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4be225eb74d86a63b083481a9fe0903832cf3cbdf9b75b666dda54f727139c49"
    end
  end

  def install
    bin.install "callbluff"
  end

  def caveats
    <<~EOS
      Run `callbluff setup` (or `callbluff setup --dry-run` to preview first)
      to connect callbluff to Antigravity, Claude Code, Cursor, OpenAI Codex,
      and Gemini CLI. Pass `--claude`, `--cursor`, `--antigravity`, `--codex`,
      or `--gemini` to configure a single tool.
    EOS
  end

  test do
    assert_match "callbluff", shell_output("#{bin}/callbluff --version")
    assert_match "assertion-weakened", shell_output("#{bin}/callbluff rules")
  end
end

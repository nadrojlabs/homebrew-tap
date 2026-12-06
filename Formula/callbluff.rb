class Callbluff < Formula
  desc "Deterministic anti-cheat in Rust for AI coding agents"
  homepage "https://callbluff.dev"
  version "0.1.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nadrojlabs/callbluff/releases/download/v0.1.7/callbluff-aarch64-apple-darwin.tar.gz"
      sha256 "1fbc25401b4c1827526fd248045d75c973ac09ac6dfc42dfaa2866dff8291727"
    else
      url "https://github.com/nadrojlabs/callbluff/releases/download/v0.1.7/callbluff-x86_64-apple-darwin.tar.gz"
      sha256 "203fee7192cc6c2a21c505960daaa182049e832496b79870b164a754009801ee"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nadrojlabs/callbluff/releases/download/v0.1.7/callbluff-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cb0abbc39ca6e977af1ac265039141d41e69cc8397b7085f13d67b9e70664ba2"
    else
      url "https://github.com/nadrojlabs/callbluff/releases/download/v0.1.7/callbluff-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eb68ec9966d8a7fc221ec020dbdbe0a9cfe3565b5340200c1a3c9a1f088029fd"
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

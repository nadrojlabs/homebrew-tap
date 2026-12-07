cask "samekit" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.3"
  sha256 arm:   "baef8a3aad8b19b74b0ae5848cb05fb5927eb8a4a7a9ad5304567503262d9925",
         intel: "b0bcd66d5ef0d104657d29a33b8279238d6b204dc61a90bf4a0e8f7ff8cbe784"

  url "https://github.com/nadrojlabs/samekit/releases/download/v#{version}/SameKit-macos-#{arch}.app.zip"
  name "SameKit"
  desc "Two-way sync for AI coding skills, global rules, and MCP servers across harnesses and machines"
  homepage "https://samekit.dev"

  depends_on macos: ">= :sonoma"

  app "SameKit.app"
  binary "#{appdir}/SameKit.app/Contents/Resources/samekit"

  uninstall quit: "dev.samekit.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/SameKit.app"],
                   must_succeed: false
    system_command "/usr/bin/pkill",
                   args: ["-x", "SameKit"],
                   must_succeed: false
    system_command "/usr/bin/open",
                   args: ["#{appdir}/SameKit.app"],
                   must_succeed: false
  end

  caveats <<~EOS
    SameKit.app has been launched into your macOS menu bar and the `samekit` CLI is linked in your PATH.
    Click the SameKit icon in the top-right menu bar (or run `samekit connect`) to pick Personal/Work
    and sign in to your personal GitHub.com account (stored isolated in ~/.samekit/gh-auth so your work
    git and gh login stay untouched).
  EOS
end

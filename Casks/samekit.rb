cask "samekit" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.4"
  sha256 arm:   "7044c5e1a92897790ad6f59a12218640371ee25b41d6f3097c1627698580af55",
         intel: "2341bd1127214134680857499a803fccea9e930bccea9c8dc5ac1d04114da727"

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

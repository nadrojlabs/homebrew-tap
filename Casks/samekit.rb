cask "samekit" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.0"
  sha256 arm:   "21193d5b60ec835f4ffc73fae30e351740866e20289f49055e32ba94a721f411",
         intel: "26e456ca98dd6cea322e34d24516c7c94bbcff530227cc77cc5af30338d18f44"

  url "https://github.com/nadrojlabs/samekit/releases/download/v#{version}/SameKit-macos-#{arch}.app.zip"
  name "SameKit"
  desc "Two-way sync for AI coding skills, global rules, and MCP servers across harnesses and machines"
  homepage "https://samekit.dev"

  depends_on macos: :sonoma

  app "SameKit.app"
  binary "#{appdir}/SameKit.app/Contents/Resources/samekit"

  # The app's background `samekit watch` can outlive the app (fixed in the app later), so stop it
  # before replacing the app, after installing, and on uninstall. Otherwise an upgrade leaves the
  # old version's watcher running next to the new one.
  preflight do
    system_command "/usr/bin/pkill",
                   args: ["-f", "SameKit.app/Contents/Resources/samekit watch"],
                   must_succeed: false
  end

  uninstall quit: "dev.samekit.app"

  uninstall_postflight do
    system_command "/usr/bin/pkill",
                   args: ["-f", "SameKit.app/Contents/Resources/samekit watch"],
                   must_succeed: false
  end

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/SameKit.app"],
                   must_succeed: false
    system_command "/usr/bin/pkill",
                   args: ["-x", "SameKit"],
                   must_succeed: false
    system_command "/usr/bin/pkill",
                   args: ["-f", "SameKit.app/Contents/Resources/samekit watch"],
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

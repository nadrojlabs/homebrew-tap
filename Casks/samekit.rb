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

  # The app's background `samekit watch` can outlive the app (to be fixed in the app), so stop it
  # before replacing the app, after installing, and on uninstall. Otherwise an upgrade leaves the
  # old version's watcher running next to the new one.
  preflight_steps do
    terminate_process "SameKit.app/Contents/Resources/samekit watch", match: :full
  end

  uninstall quit: "dev.samekit.app"

  uninstall_postflight_steps do
    terminate_process "SameKit.app/Contents/Resources/samekit watch", match: :full
  end

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/SameKit.app"], must_succeed: false
    terminate_process "SameKit"
    terminate_process "SameKit.app/Contents/Resources/samekit watch", match: :full
    run "/usr/bin/open", args: ["{{appdir}}/SameKit.app"], must_succeed: false
  end

  caveats <<~EOS
    SameKit.app has been launched into your macOS menu bar and the `samekit` CLI is linked in your PATH.
    Click the SameKit icon in the top-right menu bar (or run `samekit connect`) to pick Personal/Work
    and sign in to your personal GitHub.com account (stored isolated in ~/.samekit/gh-auth so your work
    git and gh login stay untouched).
  EOS
end

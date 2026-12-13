cask "samekit" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.0"
  sha256 arm:   "8cc62fa9a43a068995fe98fba7d273cd55ae29bb86681f5ec9667702c04809de",
         intel: "c8dd6029bd34861e7803a216e0709a64e42cb11664226b7e63b15576ed19291d"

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
    # Reopen the new app. Right after the swap macOS can briefly report it as missing its
    # executable, so re-register it and retry for a few seconds.
    run "/bin/sh", args: ["-c", <<~SH, "sh", "{{appdir}}/SameKit.app"], must_succeed: false
      ls=/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister
      sleep 1
      [ -x "$ls" ] && "$ls" -f "$1" >/dev/null 2>&1
      for i in 1 2 3 4 5 6 7 8 9 10; do
        /usr/bin/pgrep -x SameKit >/dev/null 2>&1 && exit 0
        /usr/bin/open "$1" && exit 0
        sleep 1
      done
      exit 0
    SH
  end

  caveats <<~EOS
    SameKit.app has been launched into your macOS menu bar and the `samekit` CLI is linked in your PATH.
    Click the SameKit icon in the top-right menu bar (or run `samekit connect`) to pick Personal/Work
    and sign in to your personal GitHub.com account (stored isolated in ~/.samekit/gh-auth so your work
    git and gh login stay untouched).
  EOS
end

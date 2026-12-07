cask "samekit-app" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.1"
  sha256 arm:   "b227e9191fa5eeed36c97a4ac231e4ad96b5e52a1ce983978a778d137b477dd1",
         intel: "07635d8c01c28a6b64db8deebdc33e07e3a7afb7259b2509688c5a4ae665110a"

  url "https://github.com/nadrojlabs/samekit/releases/download/v#{version}/SameKit-macos-#{arch}.app.zip"
  name "SameKit"
  desc "Native macOS menu bar app for syncing AI coding skills, rules, and MCP servers"
  homepage "https://samekit.dev"

  depends_on macos: ">= :sonoma"

  app "SameKit.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/SameKit.app"],
                   must_succeed: false
  end

  caveats <<~EOS
    Launch SameKit from Applications or run:
      open /Applications/SameKit.app

    SameKit runs in your macOS menu bar (no Dock icon) and embeds the samekit engine.
  EOS
end

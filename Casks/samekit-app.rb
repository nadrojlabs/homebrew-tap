cask "samekit-app" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.0"
  sha256 arm:   "7b5d7c19096d0cc1770f7c40266e94805d3098c52a56297d47f7dfc5c29d02f6",
         intel: "a3347cc2bd94cf781cea4dcd50d4b20198e7540693089cc77af86956691c0e16"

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

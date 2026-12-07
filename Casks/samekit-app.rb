cask "samekit-app" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.0"
  sha256 arm:   "35ae74dad0bd1f2970713f3a1bafc878053eead99a8fd4a244f2f628ced47e40",
         intel: "9537d6ff7fd2065b1a2809e45bef4c09ec71f3ec67a946cf7bc1f32994c9e763"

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

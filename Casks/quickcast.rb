cask "quickcast" do
  version "1.2.0"
  sha256 "9c25a35e1d4401042c10664f7706c84fbb30485ca95ee80e1c61c63dcbb01990"

  url "https://github.com/smedikon/QuickCast/releases/latest/download/QuickCast-#{version}-universal.dmg"
  name "QuickCast"
  desc "Local screen and camera recorder with built-in MP4 and GIF editor"
  homepage "https://smedikon.github.io/QuickCast/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "QuickCast.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/QuickCast.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/QuickCast",
    "~/Library/Preferences/com.quickcast.mac.plist",
    "~/Library/Saved Application State/com.quickcast.mac.savedState",
  ]
end

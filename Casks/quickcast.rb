cask "quickcast" do
  version "1.2.5"
  sha256 "cb1e2c7ef4f5136dce5d7f6022d5d0324c1cd3eb9defe37d26b57b6ecbe6ac52"

  url "https://github.com/smedikon/QuickCast/releases/download/v#{version}/QuickCast-#{version}-universal.dmg"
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

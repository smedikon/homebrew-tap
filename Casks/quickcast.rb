cask "quickcast" do
  version "1.2.1"
  sha256 "f80684a07b289e88edfcd72258c00652c4cdeffd38849485e0a277b9bc6b4a03"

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

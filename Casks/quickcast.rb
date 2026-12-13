cask "quickcast" do
  version "2.0.2"
  sha256 "58d4f5db86a682099bb791c0d4f5fe3a41424dfa9ab778ba8ff86f494f16dee9"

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

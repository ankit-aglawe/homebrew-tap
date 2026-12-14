cask "sweepy" do
  version "0.1.1"
  sha256 "6efb9ae04ced8a5f0c2f7a7404bedec2f33f29c09c38ed219cd7f25848690218"

  url "https://github.com/ankit-aglawe/sweepy/releases/download/v#{version}/Sweepy_#{version}_aarch64.dmg"
  name "Sweepy"
  desc "Cleaner for AI coding tools, caches and forgotten dev servers"
  homepage "https://sweepy.sh/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Sweepy.app"
  binary "#{appdir}/Sweepy.app/Contents/MacOS/sweepy-cli", target: "sweepy"

  zap trash: [
    "~/Library/Application Support/sh.sweepy.app",
    "~/Library/Caches/sh.sweepy.app",
    "~/Library/Preferences/sh.sweepy.app.plist",
    "~/Library/Saved Application State/sh.sweepy.app.savedState",
    "~/Library/WebKit/sh.sweepy.app",
  ]
end

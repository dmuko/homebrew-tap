cask "wim" do
  version "1.0.22.1"
  sha256 "b0f5554c9e54f6951aa03dfe099280b18aef5e553bc8adf900bbe6e8ba2ad01a"

  url "https://github.com/dmuko/Wim/releases/download/wim-#{version}/Wim-#{version}.dmg"
  name "Wim"
  desc "Keyboard-driven WebKit browser with Vim keys, a fork of Search"
  homepage "https://github.com/dmuko/Wim"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Wim.app"

  zap trash: [
    "~/Library/Application Support/Wim",
    "~/Library/Caches/com.dmuko.wim",
    "~/Library/HTTPStorages/com.dmuko.wim",
    "~/Library/Preferences/com.dmuko.wim.plist",
    "~/Library/Saved Application State/com.dmuko.wim.savedState",
    "~/Library/WebKit/com.dmuko.wim",
  ]
end

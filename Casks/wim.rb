cask "wim" do
  version "1.0.22.4"
  sha256 "5dbb42d6eb918579f5cf9ad880721d1a62aedb943366828c0fec1850206a0d55"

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

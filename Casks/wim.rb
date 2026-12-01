cask "wim" do
  version "1.0.22.5"
  sha256 "7076cd20f2d3d179b15c4879b380b77081a8972e09d216604158a2428625a3c6"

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

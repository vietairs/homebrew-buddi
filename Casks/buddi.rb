cask "buddi" do
  version "0.2.62"
  sha256 "eb9b6dc34ca423ed7bc3dcb3c5596db8bd18c3c1b5808005354c7ec988862a5c"

  url "https://github.com/vietairs/buddi-releases/releases/download/v#{version}/buddi-#{version}.dmg"
  name "Buddi"
  desc "Companion for coding agents in the notch"
  homepage "https://vietairs.github.io/buddi-releases/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "buddi.app"

  uninstall quit: "com.hvnguyen.buddi"

  zap trash: [
    "~/Library/Application Support/buddi",
    "~/Library/Caches/com.hvnguyen.buddi",
    "~/Library/Preferences/com.hvnguyen.buddi.plist",
  ]
end

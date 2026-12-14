cask "airy" do
  version "0.1.1"
  sha256 "52bdc0087bd3e8be33b5cf30715ad12e9c87e5a37da9fee596b701299f29e950"

  url "https://github.com/pinsdev24/airy/releases/download/v#{version}/Airy-#{version}.dmg"
  name "Airy"
  desc "Open-source Mac cleaner that only ever moves files to the Trash"
  homepage "https://github.com/pinsdev24/airy"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sequoia"

  app "Airy.app"

  zap trash: [
    "~/Library/Application Support/Airy",
    "~/Library/Caches/io.github.pinsdev24.airy",
    "~/Library/HTTPStorages/io.github.pinsdev24.airy",
    "~/Library/Preferences/io.github.pinsdev24.airy.plist",
  ]
end

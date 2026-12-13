cask "airy" do
  version "0.1.0"
  sha256 "03d7487cb0dad38fb6edcc476d7628bf53c0acacfe068da52fe244ec6febad12"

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

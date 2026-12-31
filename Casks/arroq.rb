cask "arroq" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.1"
  sha256 arm:   "1edcee5b265cc3e482b3d58802629e18b15c81988738d32ef9639d14ef9c5158",
         intel: "6c13e79174e8478986ada90e2c647175850a6577c9044ca4ee8a4891075047cd"

  url "https://downloads.arroq.dev/v#{version}/Arroq_#{version}_#{arch}.dmg"
  name "Arroq"
  desc "Native SQL workbench and zero-trust query gateway"
  homepage "https://arroq.dev"

  livecheck do
    url "https://downloads.arroq.dev/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  # The in-app updater replaces the bundle in place.
  auto_updates true
  depends_on macos: ">= :ventura"

  app "Arroq.app"

  zap trash: [
    "~/.arroq",
    "~/Library/Application Support/dev.arroq.*",
    "~/Library/Caches/dev.arroq.*",
    "~/Library/Preferences/dev.arroq.*.plist",
  ]
end

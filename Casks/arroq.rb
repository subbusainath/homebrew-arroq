cask "arroq" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.2"
  sha256 arm:   "899c044f49f4ca616e87aefbfe0f59e573efc049b4bac9b495df664d1166547c",
         intel: "22424b8babb2f633f2a43001a80efa142572ba544370f4cab2f17f762efe5087"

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

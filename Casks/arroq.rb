cask "arroq" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "beb23db65fded6ed7b7c30a0b72429a760320fd7e2722c788248acdbfb2d9930",
         intel: "bea41753f71cc6513c7f989c53ad4a295724cbac2fd0e89631e83e764b285233"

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

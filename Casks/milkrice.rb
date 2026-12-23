cask "milkrice" do
  arch arm: "aarch64"

  version "0.1.1"
  sha256 "bc5111f6b92c5efcaa7b227f592232157e27dc10c792699fc6f472b1ebb3762d"

  url "https://github.com/thekindofme/milkrice/releases/download/v#{version}/Milkrice_#{version}_#{arch}.dmg"
  name "Milkrice"
  desc "Local-first AI meeting notes"
  homepage "https://milkrice.yasithfernando.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Milkrice.app"
  binary "#{appdir}/Milkrice.app/Contents/MacOS/milkrice-cli", target: "milkrice"

  zap trash: [
    "~/Library/Application Support/Margin",
    "~/Library/Application Support/Milkrice",
    "~/Library/Caches/com.yasithfernando.margin",
    "~/Library/Caches/com.yasithfernando.milkrice",
    "~/Library/Preferences/com.yasithfernando.margin.plist",
    "~/Library/Preferences/com.yasithfernando.milkrice.plist",
    "~/Library/Saved Application State/com.yasithfernando.milkrice.savedState",
  ]
end

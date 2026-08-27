cask "pocket-cvi" do
  version "1.0.1"
  sha256 "d9e458bbb7c1e9abcf62405e9b3f5b3f4ac7e6e5f99fd5f1ca920285440d93a0"

  url "https://downloads.nullbase.eu/pocketcvi/PocketCVI-#{version}.dmg"
  name "Pocket CVI"
  desc "Color picker and brand-kit manager"
  homepage "https://pocketcvi.com/"

  livecheck do
    url "https://downloads.nullbase.eu/pocketcvi/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :tahoe

  app "PocketCVI.app"

  zap trash: [
    "~/Library/Application Support/PocketCVI",
    "~/Library/Caches/eu.nullbase.PocketCVI",
    "~/Library/HTTPStorages/eu.nullbase.PocketCVI",
    "~/Library/Preferences/eu.nullbase.PocketCVI.plist",
    "~/Library/Saved Application State/eu.nullbase.PocketCVI.savedState",
    "~/Library/WebKit/eu.nullbase.PocketCVI",
  ]
end

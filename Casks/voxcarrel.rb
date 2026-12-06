cask "voxcarrel" do
  version "0.9.6"
  sha256 "3d1f52fe58530d5c9876dce67d07fd0d982b4178d97b5478ace76dbd85e265a0"

  url "https://github.com/gemglobalventures/voxcarrel/releases/download/v#{version}/VoxCarrel-#{version}.zip",
      verified: "github.com/gemglobalventures/voxcarrel/"
  name "VoxCarrel"
  desc "Library manager for audiobooks, ebooks and comics"
  homepage "https://voxcarrel.com/"

  livecheck do
    url "https://github.com/gemglobalventures/voxcarrel/releases/download/updates/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "VoxCarrel.app"

  # The library of books is the owner's and is never removed.
  zap trash: [
    "~/Library/Application Support/VoxCarrel",
    "~/Library/Caches/app.voxcarrel.VoxCarrel",
    "~/Library/Caches/VoxCarrel",
    "~/Library/HTTPStorages/app.voxcarrel.VoxCarrel",
    "~/Library/Preferences/app.voxcarrel.VoxCarrel.plist",
    "~/Library/Saved Application State/app.voxcarrel.VoxCarrel.savedState",
  ]
end

cask "voxcarrel" do
  version "0.8.0"
  sha256 "844997ebc0074dd6c1f9389d95ec94e3c58e65b47ceaef9f3ee0c13e1635e2b9"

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

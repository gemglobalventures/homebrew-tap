cask "bookmend" do
  version "0.2.3"
  sha256 "3016aed5f11c0c3f9d8f52f80097b00425de8cbc54d3faa159d9a39db754506f"

  url "https://github.com/gvdb-dev/bookmend/releases/download/v#{version}/bookmend-#{version}.zip"
  name "BookMend"
  desc "Finds and mends damaged audiobook files (M4B, M4A, MP3)"
  homepage "https://github.com/gvdb-dev/bookmend"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  binary "bookmend"

  # BookMend keeps no settings or caches of its own. Undo files sit beside the books
  # they belong to and are the owner's, so nothing is removed on zap.
end

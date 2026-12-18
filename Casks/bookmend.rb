cask "bookmend" do
  version "0.2.1"
  sha256 "967ca0db22149508a1f39229d71d31f4e797e3d0b59cde971ed4c153221043ef"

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

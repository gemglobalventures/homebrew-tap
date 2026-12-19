cask "bookmend" do
  version "0.2.2"
  sha256 "76f936a7040efbcad0bccdcdc3b7240fa98c853b47a60ad39f48da06aa1c48c7"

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

cask "bookmend" do
  version "0.2.4"
  sha256 "07d84d90c6528bbeef59e1e5a0b1a63fa50c303920c6f41087dcf561d873b3f8"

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

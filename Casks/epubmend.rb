cask "epubmend" do
  version "0.1.0"
  sha256 "d9c0728f6f5c128931057387e80b9c8ced3d0bd00b3c8f818c76ab63722184c0"

  url "https://github.com/gvdb-dev/epubmend/releases/download/v#{version}/epubmend-#{version}.zip"
  name "epubmend"
  desc "Finds and mends faults in EPUB books"
  homepage "https://github.com/gvdb-dev/epubmend"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  binary "epubmend"

  # epubmend's only file of its own is the put-back log. Mended books rest on it to be put
  # back, so it is the owner's and is not removed on zap.
end

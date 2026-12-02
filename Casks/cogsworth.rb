cask "cogsworth" do
  version "0.1.0"
  sha256 "fa239adeaf567be6490b83f97cccf54f1242b4ed6f0c5c37bd0d9b584b4d6901"

  url "https://github.com/zepuff/homebrew-cogsworth/releases/download/v0.1.0/Cogsworth-macos-arm64.zip"
  name "Cogsworth"
  desc "Generate daily work reports from local screen observations"
  homepage "https://github.com/zepuff/homebrew-cogsworth"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Cogsworth.app"
end

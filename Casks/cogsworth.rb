cask "cogsworth" do
  version "1.0.6"
  sha256 "936bb0c247a1524977589ecf15ebba2d32dc84f641cc845f8d45e7861ec837d3"

  url "https://github.com/zepuff/homebrew-cogsworth/releases/download/v1.0.6/Cogsworth-macos-arm64.zip"
  name "Cogsworth"
  desc "Generate daily work reports from local screen observations"
  homepage "https://github.com/zepuff/homebrew-cogsworth"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Cogsworth.app"
  binary "#{appdir}/Cogsworth.app/Contents/Resources/tiktak"
  uninstall quit: "local.cogsworth.app"

  caveats <<~EOS
    Run tiktak to launch Cogsworth.
    If macOS blocks Cogsworth, dismiss the warning and choose Open Anyway for
    Cogsworth under System Settings > Privacy & Security.
    Check the running version in the Cogsworth menu after upgrading.
    If the old version is still running, quit and reopen Cogsworth.
    Choose Start Capture to set up Screen Recording if macOS requests it.
  EOS
end

cask "cogsworth" do
  version "1.0.3"
  sha256 "90a808e10113efc99b2027a905373e0ea80ea95943bd77a9e011d9d0ee631ad8"

  url "https://github.com/zepuff/homebrew-cogsworth/releases/download/v1.0.3/Cogsworth-macos-arm64.zip"
  name "Cogsworth"
  desc "Generate daily work reports from local screen observations"
  homepage "https://github.com/zepuff/homebrew-cogsworth"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Cogsworth.app"

  postflight do
    bundle = appdir/"Cogsworth.app"
    reset = system_command "/usr/bin/tccutil", args: ["reset", "ScreenCapture", "local.cogsworth.app"],
                            must_succeed: false, print_stderr: true
    unless reset&.success?
      warn "Could not reset Cogsworth's Screen Recording permission."
    end

    assessment = system_command "/usr/sbin/spctl", args: ["--assess", "--type", "execute", bundle],
                                must_succeed: false, print_stderr: false
    unless assessment&.success?
      system_command "/usr/bin/open", args: [bundle], must_succeed: false, print_stderr: false
      settings = system_command "/usr/bin/open",
                                 args: ["x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?Security"],
                                 must_succeed: false
      unless settings&.success?
        warn "Open System Settings > Privacy & Security > Security, then choose Open Anyway for Cogsworth."
      end
    end
  end

  caveats <<~EOS
    If macOS blocks Cogsworth, dismiss the warning and choose Open Anyway for
    Cogsworth under System Settings > Privacy & Security.
    Installing or upgrading resets Screen Recording permission for Cogsworth.
    Then choose Start Capture in the Cogsworth menu to set up Screen Recording.
  EOS
end

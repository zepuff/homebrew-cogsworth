cask "cogsworth" do
  version "0.1.3"
  sha256 "50b18ee94a2f28291105acbd2d0d65b84eeb65cc4cbb7bae7431ce570a51b1c5"

  url "https://github.com/zepuff/homebrew-cogsworth/releases/download/v0.1.3/Cogsworth-macos-arm64.zip"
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
      settings = system_command "/usr/bin/open",
                                 args: ["x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension"],
                                 must_succeed: false
      unless settings&.success?
        system_command "/usr/bin/open", args: ["-b", "com.apple.systempreferences"], must_succeed: false
      end
      system_command "/usr/bin/open", args: [bundle], must_succeed: false, print_stderr: false
    end
  end

  caveats <<~EOS
    If macOS blocks Cogsworth, dismiss the warning and choose Open Anyway for
    Cogsworth under System Settings > Privacy & Security.
    Installing or upgrading resets Screen Recording permission for Cogsworth.
    Then choose Start Capture in the Cogsworth menu to set up Screen Recording.
  EOS
end

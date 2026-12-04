cask "cogsworth" do
  version "0.1.1"
  sha256 "29ff31267b81f09ae8a4a39eb28bfdde96db3df88068d8f460ec26a75693cad4"

  url "https://github.com/zepuff/homebrew-cogsworth/releases/download/v0.1.1/Cogsworth-macos-arm64.zip"
  name "Cogsworth"
  desc "Generate daily work reports from local screen observations"
  homepage "https://github.com/zepuff/homebrew-cogsworth"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Cogsworth.app"

  postflight do
    bundle = appdir/"Cogsworth.app"
    quarantine = system_command "/usr/bin/xattr", args: ["-p", "com.apple.quarantine", bundle],
                                must_succeed: false, print_stderr: false
    if quarantine&.success?
      assessment = system_command "/usr/sbin/spctl", args: ["--assess", "--type", "execute", bundle],
                                  must_succeed: false, print_stderr: false
      unless assessment&.success?
        system_command "/usr/bin/open", args: [bundle], must_succeed: false, print_stderr: false
        system_command "/usr/bin/open", args: ["x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension"],
                                       must_succeed: false
      end
    end
  end

  caveats <<~EOS
    If macOS blocks Cogsworth, dismiss the warning and choose Open Anyway for
    Cogsworth under System Settings > Privacy & Security.
    Then choose Start Capture in the Cogsworth menu to set up Screen Recording.
  EOS
end

cask "cogsworth" do
  version "1.0.4"
  sha256 "db29fc6f4d0b1d7efb556622fba63a21d8c774f2a29596e39f298f70d84aad62"

  url "https://github.com/zepuff/homebrew-cogsworth/releases/download/v1.0.4/Cogsworth-macos-arm64.zip"
  name "Cogsworth"
  desc "Generate daily work reports from local screen observations"
  homepage "https://github.com/zepuff/homebrew-cogsworth"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Cogsworth.app"
  uninstall quit: "local.cogsworth.app"

  postflight do
    bundle = appdir/"Cogsworth.app"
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
    Check the running version in the Cogsworth menu after upgrading.
    If the old version is still running, quit and reopen Cogsworth.
    Choose Start Capture to set up Screen Recording if macOS requests it.
  EOS
end

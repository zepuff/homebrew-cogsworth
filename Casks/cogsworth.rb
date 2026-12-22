cask "cogsworth" do
  version "1.0.5"
  sha256 "5c99764f9f10fe808d0b6e8d1786216597a42e7330f49505bd319b03c68f15ea"

  url "https://github.com/zepuff/homebrew-cogsworth/releases/download/v1.0.5/Cogsworth-macos-arm64.zip"
  name "Cogsworth"
  desc "Generate daily work reports from local screen observations"
  homepage "https://github.com/zepuff/homebrew-cogsworth"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Cogsworth.app"
  uninstall quit: "local.cogsworth.app"

  postflight_steps do
    script = <<~'SH'
      /usr/bin/open "$1" || true
      /usr/sbin/spctl --assess --type execute "$1"
      [ "$?" -eq 3 ] || exit 0

      # Launch Services can return before the menu bar app starts.
      uid=$(/usr/bin/id -u) || exit 0
      for attempt in 1 2 3 4 5; do
        /bin/sleep 1
        /usr/bin/pgrep -x -u "$uid" Cogsworth >/dev/null
        [ "$?" -eq 1 ] || exit 0
      done
      /usr/bin/open "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?Security"
    SH
    run "/bin/sh", args: ["-c", script, "cogsworth", "{{appdir}}/Cogsworth.app"],
                   must_succeed: false, print_stderr: false
  end

  caveats <<~EOS
    If macOS blocks Cogsworth, dismiss the warning and choose Open Anyway for
    Cogsworth under System Settings > Privacy & Security.
    Check the running version in the Cogsworth menu after upgrading.
    If the old version is still running, quit and reopen Cogsworth.
    Choose Start Capture to set up Screen Recording if macOS requests it.
  EOS
end

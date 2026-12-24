cask "phonedesk" do
  version "3.45.1"

  on_arm do
    sha256 "81573f4c98c0cb731feabe84e4083a179fbf8858d863949077d2ed37109062b3"
    url "https://github.com/realgarit/phonedesk/releases/download/v#{version}/phonedesk-osx-arm64.zip"
  end
  on_intel do
    sha256 "7ded3e7dcab1f56465fb2075e8918c407ec160ecff26114748e103b976b8d27e"
    url "https://github.com/realgarit/phonedesk/releases/download/v#{version}/phonedesk-osx-x64.zip"
  end

  name "PhoneDesk"
  desc "Microsoft Teams Phone System administration made simple"
  homepage "https://github.com/realgarit/phonedesk"

  depends_on macos: :sequoia

  app "PhoneDesk.app"

  # The app is ad-hoc signed (not notarized); clear quarantine so
  # Gatekeeper does not block the launch.
  # {{appdir}} is a Homebrew token, expanded at install time.
  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/PhoneDesk.app"]
  end

  zap trash: "~/Library/Preferences/ch.realgar.teams-phonemanager.plist"
end

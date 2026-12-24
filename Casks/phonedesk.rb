cask "phonedesk" do
  version "3.45.0"

  on_arm do
    sha256 "92559a0b6974c82bab6fecd5d951924b9cc61982d8c65fe3d945f146124d2c44"
    url "https://github.com/realgarit/phonedesk/releases/download/v#{version}/phonedesk-osx-arm64.zip"
  end
  on_intel do
    sha256 "c3ab293a313f4362b356b572e0cc75c3955e6a91f295da2ab28036b8dab68c1d"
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

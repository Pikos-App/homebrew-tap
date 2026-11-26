cask "pikos@beta" do
  version "0.5.1"
  sha256 "2aaa57b6c0b28a8807a7a0824fa14b64927a141d968ae008f2dec9875b257d53"

  url "https://github.com/pikos-app/pikos/releases/download/v#{version}/Pikos-macos-universal.dmg"
  name "Pikos Beta"
  desc "Local-first notes, tasks, and calendar in one app (prerelease)"
  homepage "https://pikos.app/"

  auto_updates true
  conflicts_with cask: "pikos"
  depends_on macos: :monterey

  app "Pikos.app"

  # Same bundle id and same workspace as the stable app, so the two are one
  # install, not two. Opening the beta upgrades the workspace schema and that
  # only goes one way: the stable app will refuse to open it afterwards. Back up
  # ~/Library/Application Support/app.pikos.desktop before switching.
  caveats <<~CAVEATS
    This is a prerelease. It shares its workspace with the stable app and
    upgrades that workspace one-way, after which Pikos 0.3.x can no longer
    open it. Back up ~/Library/Application Support/app.pikos.desktop first.
  CAVEATS

  zap trash: [
    "~/Library/Application Support/app.pikos.desktop",
    "~/Library/Caches/app.pikos.desktop",
    "~/Library/Logs/app.pikos.desktop",
    "~/Library/Saved Application State/app.pikos.desktop.savedState",
    "~/Library/WebKit/app.pikos.desktop",
  ]
end

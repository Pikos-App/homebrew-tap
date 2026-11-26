cask "pikos" do
  version "0.5.1"
  sha256 "2aaa57b6c0b28a8807a7a0824fa14b64927a141d968ae008f2dec9875b257d53"

  url "https://github.com/pikos-app/pikos/releases/download/v#{version}/Pikos-macos-universal.dmg"
  name "Pikos"
  desc "Local-first notes, tasks, and calendar in one app"
  homepage "https://pikos.app/"

  # Ships its own updater, so Homebrew should not treat a self-updated copy as
  # an outdated install.
  auto_updates true
  conflicts_with cask: "pikos@beta"
  depends_on macos: :big_sur

  app "Pikos.app"

  # Your workspace lives in Application Support. `brew uninstall` leaves it
  # alone; only `--zap` takes it, which is what zap is for.
  zap trash: [
    "~/Library/Application Support/app.pikos.desktop",
    "~/Library/Caches/app.pikos.desktop",
    "~/Library/Logs/app.pikos.desktop",
    "~/Library/Saved Application State/app.pikos.desktop.savedState",
    "~/Library/WebKit/app.pikos.desktop",
  ]
end

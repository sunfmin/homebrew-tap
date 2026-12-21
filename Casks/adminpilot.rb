cask "adminpilot" do
  version "0.1.3"
  sha256 "1ac6ffd7aa563efbaefb5bdb7d7bf9c49d7d1387680f146f7ad5072235dd70fb"

  url "https://github.com/sunfmin/homebrew-tap/releases/download/adminpilot-v0.1.3/adminpilot-0.1.3-macos-universal.zip"
  name "AdminPilot"
  desc "Toggle temporary administrator access from the menu bar with SAP Privileges"
  homepage "https://github.com/sunfmin/AdminPilot"

  depends_on macos: ">= :sequoia"

  app "AdminPilot.app"
  binary "#{appdir}/AdminPilot.app/Contents/Resources/AdminPilot.zsh", target: "apsudo"

  uninstall quit: "io.github.sunfmin.adminpilot"

  zap trash: "~/Library/Preferences/io.github.sunfmin.adminpilot.plist"

  caveats <<~EOS
    Requires SAP Privileges in /Applications. Launch AdminPilot to enable the
    menu bar icon and hotkey. Right-click the shield to enable Open at Login.
  EOS
end

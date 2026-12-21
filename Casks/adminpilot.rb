cask "adminpilot" do
  version "0.1.2"
  sha256 "7219a3cdbc913ca25a3658deb7fe76bc60132f97df9db0306882c2f70655cef3"

  url "https://github.com/sunfmin/homebrew-tap/releases/download/adminpilot-v0.1.2/adminpilot-0.1.2-macos-universal.zip"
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

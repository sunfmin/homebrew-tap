cask "crochet-app" do
  version "0.1.15"
  sha256 "fc7e567253849867e98be0cc3fb37dcd86f59a7fa9ed77e2e5ef7dacf37da92d"

  url "https://github.com/sunfmin/homebrew-tap/releases/download/crochet-v#{version}/crochet-app-#{version}-macos.zip"
  name "crochet"
  desc "Crochet patterns opened, checked, charted and followed along, for people"
  homepage "https://github.com/sunfmin/crochet"

  depends_on macos: ">= :sonoma"

  app "crochet.app"

  # The app is signed ad hoc and not notarized, so Gatekeeper refuses it
  # while the quarantine flag Homebrew sets on every download is on it.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/crochet.app"]
  end

  caveats <<~EOS
    #{appdir}/crochet.app is signed ad hoc and not notarized: this cask removes
    its quarantine flag, so it opens as the crochet formula's binary runs, trusted as this tap is.
  EOS
end

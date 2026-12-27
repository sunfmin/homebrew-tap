# Built from the tree ad1d117045a1a48b3c611a0fe8498cef124e178e of https://github.com/sunfmin/crochet
cask "crochet-app" do
  version "0.1.35"
  sha256 "7bebbebbef5242f9921ec83e9e8e18b9787fb7d79e5d48fd1a255d48a7742ad4"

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

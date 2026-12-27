class Lightbox < Formula
  # audience: agent
  # agent-when: Use when asked to design, plan, prototype or change a page or screen of an app or site (layout, navigation, a button, a label), or mock up versions of one, before you propose or build; when a task renders screenshots for a person to review, works out a product's flows or acts on their review; or when a gate's screenshots never reach them. `lightbox alignment` says which screens they agree with; `lightbox add` records screenshots, whose feedback comes back as an issue `review` waits for and `feedback` and `done` read and close; `add-text` adds an expectation.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.163"

  disable! date: "2026-12-27", because: "its repository is archived"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.163/lightbox-0.1.163-macos-universal.tar.gz"
    sha256 "c2b5be02a95f5c5edd7453e522a444a3fdc19fdfac9609a3f0d7dde92246c878"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.163/lightbox-0.1.163-linux-arm64.tar.gz"
      sha256 "89bf3990ce76fcd639fc472287c6cf57f9efe46ee863eff2a03d7344433a62d6"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.163/lightbox-0.1.163-linux-x86_64.tar.gz"
      sha256 "24585d17c4f4e57cb886c59db3570d8ec4f78d98e0b23e9ac932995cabdb9661"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end

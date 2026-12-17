class Lightbox < Formula
  # audience: agent
  # agent-when: Use when asked to design, plan, prototype or change a page or screen of an app or site (layout, navigation, a button, a label), or mock up versions of one, before you propose or build; when a task renders screenshots for a person to review, works out a product's flows or acts on their review; or when a gate's screenshots never reach them. `lightbox alignment` says which screens they agree with; `lightbox add` records screenshots, whose feedback comes back as an issue `review` waits for and `feedback` and `done` read and close; `add-text` adds an expectation.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.146"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.146/lightbox-0.1.146-macos-universal.tar.gz"
    sha256 "9b730560a4670c3a4e2198e6d915e80128d407fd321ce2296338840391dfdd09"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.146/lightbox-0.1.146-linux-arm64.tar.gz"
      sha256 "717dbc17d454114ca59b8e453f0cbd5ae48889c65db744c69a6c8aa3ded1adc0"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.146/lightbox-0.1.146-linux-x86_64.tar.gz"
      sha256 "e3f03db3d20971aaafe0aefb59a6ceaa4d76068673fb201eeeb4e0b3469e6e50"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end

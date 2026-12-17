class Lightbox < Formula
  # audience: agent
  # agent-when: Use when asked to design, plan, prototype or change a page or screen of an app or site (layout, navigation, a button, a label), or mock up versions of one, before you propose or build; when a task renders screenshots for a person to review, works out a product's flows or acts on their review; or when a gate's screenshots never reach them. `lightbox alignment` says which screens they agree with; `lightbox add` records screenshots, whose feedback comes back as an issue `review` waits for and `feedback` and `done` read and close; `add-text` adds an expectation.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.145"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.145/lightbox-0.1.145-macos-universal.tar.gz"
    sha256 "544422c1497cabf957f3144e9f5f7f3263919b0f1867e0237c817793965a0895"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.145/lightbox-0.1.145-linux-arm64.tar.gz"
      sha256 "077c6051d1b2abea95b204a5ca13c53870704a0b688e80d7c5aee2372e48baec"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.145/lightbox-0.1.145-linux-x86_64.tar.gz"
      sha256 "d81d4de2a6ef34250711a2a35cfb6fa9739432e1636c147e86124425f299c8c6"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end

class Lightbox < Formula
  # audience: agent
  # agent-when: Use when asked to design, plan, prototype or change a page or screen of an app or site (layout, navigation, a button, a label), or mock up versions of one, before you propose or build; when a task renders screenshots for a person to review, works out a product's flows or acts on their review; or when a gate's screenshots never reach them. `lightbox alignment` says which screens they agree with; `lightbox add` records screenshots, whose feedback comes back as an issue `review` waits for and `feedback` and `done` read and close; `add-text` adds an expectation.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.155"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.155/lightbox-0.1.155-macos-universal.tar.gz"
    sha256 "1dd1785c8733bfb3da448a4e2c52b8b99b2e3ff4335509141a36797b5b48b50c"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.155/lightbox-0.1.155-linux-arm64.tar.gz"
      sha256 "1bfb0c863202901c38c5cdde00701d0ae724cdcde889b9996c325f1a90d6359f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.155/lightbox-0.1.155-linux-x86_64.tar.gz"
      sha256 "e8a89d5b67a3e1fcd380567c0f02dafefd63eb45e79358184ac933fb51b43ac6"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end

class Lightbox < Formula
  # audience: agent
  # agent-when: Use when asked to design, plan, prototype or change a page or screen of an app or site (layout, navigation, a button, a label), or mock up versions of one, before you propose or build; when a task renders screenshots for a person to review, works out a product's flows or acts on their review; or when a gate's screenshots never reach them. `lightbox alignment` says which screens they agree with; `lightbox add` records screenshots, whose feedback comes back as an issue `review` waits for and `feedback` and `done` read and close; `add-text` adds an expectation.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.151"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.151/lightbox-0.1.151-macos-universal.tar.gz"
    sha256 "fed65ddbb2044227dd4d634fd06189400fc6622c96b71de895ba0a6031f3413d"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.151/lightbox-0.1.151-linux-arm64.tar.gz"
      sha256 "c27d4d553c80d2f8ade6a0171eba10a8fcf60992f15c01f5aa06b733ba60511c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.151/lightbox-0.1.151-linux-x86_64.tar.gz"
      sha256 "d9b11ab388fd5283cc3d0b09961bc95df7aef3f5c397b608bad629cdc34e9805"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end

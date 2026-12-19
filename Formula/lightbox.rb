class Lightbox < Formula
  # audience: agent
  # agent-when: Use when asked to design, plan, prototype or change a page or screen of an app or site (layout, navigation, a button, a label), or mock up versions of one, before you propose or build; when a task renders screenshots for a person to review, works out a product's flows or acts on their review; or when a gate's screenshots never reach them. `lightbox alignment` says which screens they agree with; `lightbox add` records screenshots, whose feedback comes back as an issue `review` waits for and `feedback` and `done` read and close; `add-text` adds an expectation.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.152"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.152/lightbox-0.1.152-macos-universal.tar.gz"
    sha256 "eebe92328eaf272d2cce4b6a013b5679c4364ae2373279eae00f95cc0d176e98"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.152/lightbox-0.1.152-linux-arm64.tar.gz"
      sha256 "a3456f243492ff9ff9be2abcfce026ee0606b3530007a1ccde98332fede03c97"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.152/lightbox-0.1.152-linux-x86_64.tar.gz"
      sha256 "cd785b2a373653e7d6fb9f4fa0500cf5a742c6b96516268fb5649484805cd46e"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end

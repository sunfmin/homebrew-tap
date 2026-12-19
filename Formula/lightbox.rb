class Lightbox < Formula
  # audience: agent
  # agent-when: Use when asked to design, plan, prototype or change a page or screen of an app or site (layout, navigation, a button, a label), or mock up versions of one, before you propose or build; when a task renders screenshots for a person to review, works out a product's flows or acts on their review; or when a gate's screenshots never reach them. `lightbox alignment` says which screens they agree with; `lightbox add` records screenshots, whose feedback comes back as an issue `review` waits for and `feedback` and `done` read and close; `add-text` adds an expectation.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.152"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.152/lightbox-0.1.152-macos-universal.tar.gz"
    sha256 "d19c7e19f5086240836a8e1cf464a8d0eeba768280e445f8bca052f914f35b2b"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.152/lightbox-0.1.152-linux-arm64.tar.gz"
      sha256 "25029dc3450cf44c0c1d354fde5f5c24842da1c1ea0370afc55bddbf140fa72c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.152/lightbox-0.1.152-linux-x86_64.tar.gz"
      sha256 "2a154ffd88f46da2d4ba35f231f4a27950649a72900f31017bc216af39c24489"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end

class Lightbox < Formula
  # audience: agent
  # agent-when: Use when asked to design, plan, prototype or change a page or screen of an app or site (layout, navigation, a button, a label), or mock up versions of one, before you propose or build; when a task renders screenshots for a person to review, works out a product's flows or acts on their review; or when a gate's screenshots never reach them. `lightbox alignment` says which screens they agree with; `lightbox add` records screenshots, whose feedback comes back as an issue `review` waits for and `feedback` and `done` read and close; `add-text` adds an expectation.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.148"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.148/lightbox-0.1.148-macos-universal.tar.gz"
    sha256 "a391caf1e5cf386f2edaf480d8685b0abd924ad3a9aefc4d8e1476fc7f46fcd7"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.148/lightbox-0.1.148-linux-arm64.tar.gz"
      sha256 "8c90f91e6bfe4ba0d5bce6a8296f7e059a43bbcbd2a47fa144fa5a93d6f43f59"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.148/lightbox-0.1.148-linux-x86_64.tar.gz"
      sha256 "f9fb957cc12213d5ebfea184a9fd83bfbfe0ffb947945a559b3fcd6a9f5faaa1"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end

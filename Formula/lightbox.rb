class Lightbox < Formula
  # audience: agent
  # agent-when: Use when asked to design, plan, prototype or change a page or screen of an app or site (layout, navigation, a button, a label), or mock up versions of one, before you propose or build; when a task renders screenshots for a person to review, works out a product's flows or acts on their review; or when a gate's screenshots never reach them. `lightbox alignment` says which screens they agree with; `lightbox add` records screenshots, whose feedback comes back as an issue `review` waits for and `feedback` and `done` read and close; `add-text` adds an expectation.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.156"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.156/lightbox-0.1.156-macos-universal.tar.gz"
    sha256 "499c16dafa2b5d925b810a39edf29ab64e15a77757924a468b893c5386f1c5cd"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.156/lightbox-0.1.156-linux-arm64.tar.gz"
      sha256 "036ccb8fa3f1306b4c7030b13ea0b8bc204471b8c8e7182853d4bc1054935b3c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.156/lightbox-0.1.156-linux-x86_64.tar.gz"
      sha256 "75f077b0350681d97dd064bfa8199b05dc82477af4173d581369ae8bcc8b4f15"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end

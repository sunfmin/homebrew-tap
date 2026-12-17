class Lightbox < Formula
  # audience: agent
  # agent-when: Use when asked to design, plan, prototype or change a page or screen of an app or site (layout, navigation, a button, a label), or mock up versions of one, before you propose or build; when a task renders screenshots for a person to review, works out a product's flows or acts on their review; or when a gate's screenshots never reach them. `lightbox alignment` says which screens they agree with; `lightbox add` records screenshots, whose feedback comes back as an issue `review` waits for and `feedback` and `done` read and close; `add-text` adds an expectation.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.144"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.144/lightbox-0.1.144-macos-universal.tar.gz"
    sha256 "32956e2201906f15011448980c7bad9b8ed85e32e1152952d838d4f036562546"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.144/lightbox-0.1.144-linux-arm64.tar.gz"
      sha256 "000ad0af60c1822e859b30ceeab3a30ba683ef7262fe0274529aae3f4d769783"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.144/lightbox-0.1.144-linux-x86_64.tar.gz"
      sha256 "d91be9ef5207d1fa00451be32859f6af2a4601b51bef6be829a37cca7c50d4eb"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end

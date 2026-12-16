class Lightbox < Formula
  # audience: agent
  # agent-when: Use when asked to design, plan or change a page or screen of an app or website (layout, navigation, a button, a label), before you propose the change; when a task renders screenshots for a person to review, works out a product's flows, or acts on their review; or when screenshots a gate drew never reach them. `lightbox alignment` says which screens they agree with; `lightbox add` records screenshots, feedback comes back as an issue; `lightbox review` waits for it; `lightbox feedback` and `done` read and close it; `lightbox add-text` adds an expectation.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.140"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.140/lightbox-0.1.140-macos-universal.tar.gz"
    sha256 "2223c938d2f83a681d1db83975a4d86b4ef4846efda6a71080a3273706520a46"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.140/lightbox-0.1.140-linux-arm64.tar.gz"
      sha256 "ccfff49740cdd27224714ad20e2d17c0104b4090404b786d130b2479591135fe"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.140/lightbox-0.1.140-linux-x86_64.tar.gz"
      sha256 "b84af0da66fe8bf67b85863d017b27bbb27b9c827a09e0d1dfec88852bcc23a5"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end

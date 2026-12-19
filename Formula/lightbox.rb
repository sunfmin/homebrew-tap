class Lightbox < Formula
  # audience: agent
  # agent-when: Use when asked to design, plan, prototype or change a page or screen of an app or site (layout, navigation, a button, a label), or mock up versions of one, before you propose or build; when a task renders screenshots for a person to review, works out a product's flows or acts on their review; or when a gate's screenshots never reach them. `lightbox alignment` says which screens they agree with; `lightbox add` records screenshots, whose feedback comes back as an issue `review` waits for and `feedback` and `done` read and close; `add-text` adds an expectation.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.154"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.154/lightbox-0.1.154-macos-universal.tar.gz"
    sha256 "e17afb20ab75e87b2e44546cf4f37dce90d61804ba9c4894d6cbe3dac504ab44"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.154/lightbox-0.1.154-linux-arm64.tar.gz"
      sha256 "4a689dfbf313365f5779e7b4d184de4608a49a9fd13a3150e1ceddd0f179c2f9"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.154/lightbox-0.1.154-linux-x86_64.tar.gz"
      sha256 "2ffd19339b6d008c1a9059340371eba816a050332622b77815a61daa6d1aeb83"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end

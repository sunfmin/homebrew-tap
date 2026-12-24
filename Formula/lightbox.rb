class Lightbox < Formula
  # audience: agent
  # agent-when: Use when asked to design, plan, prototype or change a page or screen of an app or site (layout, navigation, a button, a label), or mock up versions of one, before you propose or build; when a task renders screenshots for a person to review, works out a product's flows or acts on their review; or when a gate's screenshots never reach them. `lightbox alignment` says which screens they agree with; `lightbox add` records screenshots, whose feedback comes back as an issue `review` waits for and `feedback` and `done` read and close; `add-text` adds an expectation.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.161"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.161/lightbox-0.1.161-macos-universal.tar.gz"
    sha256 "d9e500cef039c927168815d04142f1c97acf081c794b5595cee488fa6dc86b62"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.161/lightbox-0.1.161-linux-arm64.tar.gz"
      sha256 "4b2a5ab8ca4ec67f8d3fa98915b1b3d60562ab3dc26cbbcf7325a55701a4bcb1"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.161/lightbox-0.1.161-linux-x86_64.tar.gz"
      sha256 "37befbd815ffe86a9eb1d6acffbf77009d1ef2528c7d67a824f0984a1ba8edf7"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end

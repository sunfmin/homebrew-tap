class Lightbox < Formula
  # audience: agent
  # agent-when: Use when asked to design, plan, prototype or change a page or screen of an app or site (layout, navigation, a button, a label), or mock up versions of one, before you propose or build; when a task renders screenshots for a person to review, works out a product's flows or acts on their review; or when a gate's screenshots never reach them. `lightbox alignment` says which screens they agree with; `lightbox add` records screenshots, whose feedback comes back as an issue `review` waits for and `feedback` and `done` read and close; `add-text` adds an expectation.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.162"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.162/lightbox-0.1.162-macos-universal.tar.gz"
    sha256 "9577ad679dd879d3539956ebded39528a1ea3ef8a1e46cf91f3cf1dd681a13db"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.162/lightbox-0.1.162-linux-arm64.tar.gz"
      sha256 "05cdcffb91cfc7efd861707009bd6ea1efedd1fcbd8d4fc6f8e044e1cedf7f65"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.162/lightbox-0.1.162-linux-x86_64.tar.gz"
      sha256 "147562ab2c01f891140067985b65c1ad783407879b0ffb96f9e6890dd0dfbd98"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end

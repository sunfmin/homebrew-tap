class Lightbox < Formula
  # audience: agent
  # agent-when: Use when asked to design, plan, prototype or change a page or screen of an app or site (layout, navigation, a button, a label), or mock up versions of one, before you propose or build; when a task renders screenshots for a person to review, works out a product's flows or acts on their review; or when a gate's screenshots never reach them. `lightbox alignment` says which screens they agree with; `lightbox add` records screenshots, whose feedback comes back as an issue `review` waits for and `feedback` and `done` read and close; `add-text` adds an expectation.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.153"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.153/lightbox-0.1.153-macos-universal.tar.gz"
    sha256 "6dd27f63587d1201706cf90dcc6d0dcfaf8c531b5f6311cf25e26ad8d1e4faec"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.153/lightbox-0.1.153-linux-arm64.tar.gz"
      sha256 "d76042f6bc04eaf9c58947ebc45181e9e5d9ed574ec31d643d0f8e132963143c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.153/lightbox-0.1.153-linux-x86_64.tar.gz"
      sha256 "6e4206f406836d3d4f5eeed3a7a9dbc71c1ae719e86eedebf6daa6b05f5de841"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end

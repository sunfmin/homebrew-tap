class Lightbox < Formula
  # audience: agent
  # agent-when: Use when asked to design, plan, prototype or change a page or screen of an app or site (layout, navigation, a button, a label), or mock up versions of one, before you propose or build; when a task renders screenshots for a person to review, works out a product's flows or acts on their review; or when a gate's screenshots never reach them. `lightbox alignment` says which screens they agree with; `lightbox add` records screenshots, whose feedback comes back as an issue `review` waits for and `feedback` and `done` read and close; `add-text` adds an expectation.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.157"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.157/lightbox-0.1.157-macos-universal.tar.gz"
    sha256 "1a5fb183e4c636f998491c28111722f522c71c9301bd6a0fc08f79dc3998f227"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.157/lightbox-0.1.157-linux-arm64.tar.gz"
      sha256 "887dc0050bf1109366918b422f4b9af28b0c96bb1bbc8f234a38675425fec2d4"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.157/lightbox-0.1.157-linux-x86_64.tar.gz"
      sha256 "7155d31ee68a90259a6b19996032105b009ec91cae02939d6dc0e635259b1449"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end

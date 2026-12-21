class Lightbox < Formula
  # audience: agent
  # agent-when: Use when asked to design, plan, prototype or change a page or screen of an app or site (layout, navigation, a button, a label), or mock up versions of one, before you propose or build; when a task renders screenshots for a person to review, works out a product's flows or acts on their review; or when a gate's screenshots never reach them. `lightbox alignment` says which screens they agree with; `lightbox add` records screenshots, whose feedback comes back as an issue `review` waits for and `feedback` and `done` read and close; `add-text` adds an expectation.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.159"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.159/lightbox-0.1.159-macos-universal.tar.gz"
    sha256 "e43108fc38fe0ef46b0042e3f5336be0c7857bd6c8063eba059c37690166bc1b"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.159/lightbox-0.1.159-linux-arm64.tar.gz"
      sha256 "29d14526155ade4e4b8bad3e6e55197e9a378c3cd67bea4dc7a7fa84e2cfce2c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.159/lightbox-0.1.159-linux-x86_64.tar.gz"
      sha256 "64d0e4752c4d1f76d7a436f02e7db476e0a35b23d62f8911542f93282b589ffb"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end

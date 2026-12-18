class Lightbox < Formula
  # audience: agent
  # agent-when: Use when asked to design, plan, prototype or change a page or screen of an app or site (layout, navigation, a button, a label), or mock up versions of one, before you propose or build; when a task renders screenshots for a person to review, works out a product's flows or acts on their review; or when a gate's screenshots never reach them. `lightbox alignment` says which screens they agree with; `lightbox add` records screenshots, whose feedback comes back as an issue `review` waits for and `feedback` and `done` read and close; `add-text` adds an expectation.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.147"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.147/lightbox-0.1.147-macos-universal.tar.gz"
    sha256 "f2857064d45490ff3fcbc2a7bd41748e4c0bff0e52043fd4c1c6847d199451d4"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.147/lightbox-0.1.147-linux-arm64.tar.gz"
      sha256 "bf69fcb3891f9d00d5999820e008922516c42c92f1cb47ea418f80916d371ed4"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.147/lightbox-0.1.147-linux-x86_64.tar.gz"
      sha256 "3176ac7f0a537625f38f21f11002055ebacc286b2d21e47a3d0a3c71fb70d325"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end

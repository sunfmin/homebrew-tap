class Lightbox < Formula
  # audience: agent
  # agent-when: Use when asked to design, plan or change a page or screen of an app or website (layout, navigation, a button, a label), before you propose the change; when a task renders screenshots for a person to review, works out a product's flows, or acts on their review; or when screenshots a gate drew never reach them. `lightbox alignment` says which screens they agree with; `lightbox add` records screenshots, feedback comes back as an issue; `lightbox review` waits for it; `lightbox feedback` and `done` read and close it; `lightbox add-text` adds an expectation.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.138"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.138/lightbox-0.1.138-macos-universal.tar.gz"
    sha256 "a4cd00716a1c3d399dd3cb71e53e2ad208b396d5b68295f93076f23e3ef5a4ab"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.138/lightbox-0.1.138-linux-arm64.tar.gz"
      sha256 "16d908a57e4dc720cd4f64d2d61750e5e6727f242f87d47c29f9ea9d6bfc5876"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.138/lightbox-0.1.138-linux-x86_64.tar.gz"
      sha256 "be359ac4556853c39acafd65313d548f39dfa010b67d3c793c2526e07ef61f30"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end

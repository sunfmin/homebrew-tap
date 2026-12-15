class Lightbox < Formula
  # audience: agent
  # agent-when: Use when asked to design, plan or change a page or screen of an app or website (layout, navigation, a button, a label), before you propose the change; when a task renders screenshots for a person to review, works out a product's flows, or acts on their review; or when screenshots a gate drew never reach them. `lightbox alignment` says which screens they agree with; `lightbox add` records screenshots, feedback comes back as an issue; `lightbox review` waits for it; `lightbox feedback` and `done` read and close it; `lightbox add-text` adds an expectation.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.139"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.139/lightbox-0.1.139-macos-universal.tar.gz"
    sha256 "1c6b552768b8e6946da65630ff9964637da2b280c12e3af4fed6b171db9c1690"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.139/lightbox-0.1.139-linux-arm64.tar.gz"
      sha256 "fe2b88f3aa56e7269eb4136410ac260514ce27d008cb62fe5a50559165a368c1"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.139/lightbox-0.1.139-linux-x86_64.tar.gz"
      sha256 "c07f8cfbfe55db98c08f7caaa37d719c98a4b026fd93acb1c9a0b544f0f65ec7"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end

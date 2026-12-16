class Lightbox < Formula
  # audience: agent
  # agent-when: Use when asked to design, plan or change a page or screen of an app or website (layout, navigation, a button, a label), before you propose the change; when a task renders screenshots for a person to review, works out a product's flows, or acts on their review; or when screenshots a gate drew never reach them. `lightbox alignment` says which screens they agree with; `lightbox add` records screenshots, feedback comes back as an issue; `lightbox review` waits for it; `lightbox feedback` and `done` read and close it; `lightbox add-text` adds an expectation.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.141"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.141/lightbox-0.1.141-macos-universal.tar.gz"
    sha256 "66bf388fd613e2aed5738a909591b99a0bfb6a42f5c40e4ba9694e2df69af68a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.141/lightbox-0.1.141-linux-arm64.tar.gz"
      sha256 "4418c667495d2a543a8619eebd61100fd8d1851812926afd12beeb825e6b7e47"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.141/lightbox-0.1.141-linux-x86_64.tar.gz"
      sha256 "c2497aadcf0c758165170e697f77a5eb4bb840d45e875b297c3b05248d594939"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end

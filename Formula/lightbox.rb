class Lightbox < Formula
  # audience: agent
  # agent-when: Use when asked to design, plan or change a page or screen of an app or website (layout, navigation, a button, a label), before you propose the change; when a task renders screenshots for a person to review, works out a product's flows, or acts on their review; or when screenshots a gate drew never reach them. `lightbox alignment` says which screens they agree with; `lightbox add` records screenshots, feedback comes back as an issue; `lightbox review` waits for it; `lightbox feedback` and `done` read and close it; `lightbox add-text` adds an expectation.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.143"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.143/lightbox-0.1.143-macos-universal.tar.gz"
    sha256 "05355d49d3af29714524910cb13b1acd7ac29dca59de186d38889d88a4d56283"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.143/lightbox-0.1.143-linux-arm64.tar.gz"
      sha256 "6856ec67dbb5cdcac7f37520563c153a157e031de484b2f4604f8c9464d62906"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.143/lightbox-0.1.143-linux-x86_64.tar.gz"
      sha256 "6942f7ed23e1606555bf153203d06fbf6468c7ea905a78d4a43986d0a45802e7"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end

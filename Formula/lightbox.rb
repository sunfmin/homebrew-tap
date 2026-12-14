class Lightbox < Formula
  # audience: agent
  # agent-when: Use when a task changes a screen or renders screenshots for a person to review, works out a product's flows, or acts on their review: `lightbox add` records them, every version of each, by repo and path, and the person's feedback comes back later as a factorium issue; `lightbox review` waits for their review and prints it; `lightbox alignment` says which screens they agree with, before you change one; `lightbox add-text` adds an expectation for them to accept or ignore; `lightbox feedback` and `lightbox done` read and close what the person said.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.129"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.129/lightbox-0.1.129-macos-universal.tar.gz"
    sha256 "3c7f17da0e12056353ec6b295aa98bb200eaeed486cea484e0e6c0d82b889dbd"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.129/lightbox-0.1.129-linux-arm64.tar.gz"
      sha256 "5158084aa3bb2e4f1080a7b89836c4e77f37f2df8f53486053167226088a0052"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.129/lightbox-0.1.129-linux-x86_64.tar.gz"
      sha256 "ee2bd1b52cc0ddf2bd800e38634ed7f5497bad1dec4c7c4b270d06955b9b8175"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end

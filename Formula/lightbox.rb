class Lightbox < Formula
  # audience: agent
  # agent-when: Use when a task changes a screen or renders screenshots for a person to review, works out a product's flows, or acts on their review: `lightbox add` records them, every version of each, by repo and path, and the person's feedback comes back later as a factorium issue; `lightbox review` waits for their review and prints it; `lightbox alignment` says which screens they agree with, before you change one; `lightbox add-text` adds an expectation for them to accept or ignore; `lightbox feedback` and `lightbox done` read and close what the person said.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.121"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.121/lightbox-0.1.121-macos-universal.tar.gz"
    sha256 "95245eb566052c02c4d5da52221e8b05b4ccaa51ead8b793f9835287fff2d0f0"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.121/lightbox-0.1.121-linux-arm64.tar.gz"
      sha256 "494b2ee7d63195b6b15f88effea4b0deaa69f28d810092bc24dc997a7edd04c3"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.121/lightbox-0.1.121-linux-x86_64.tar.gz"
      sha256 "09216af7cf067cf2af7d83b9ddec668549c5f2a584dc9c3e3952a1807507ca99"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end

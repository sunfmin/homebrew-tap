class Lightbox < Formula
  # audience: agent
  # agent-when: Use when a task changes a screen or renders screenshots for a person to review, works out a product's flows, or acts on their review: `lightbox add` records them, every version of each, by repo and path, and the person's feedback comes back later as a factorium issue; `lightbox review` waits for their review and prints it; `lightbox alignment` says which screens they agree with, before you change one; `lightbox add-text` adds an expectation for them to accept or ignore; `lightbox feedback` and `lightbox done` read and close what the person said.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.132"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.132/lightbox-0.1.132-macos-universal.tar.gz"
    sha256 "2c42fd38f84e12bb0c672da4066403878b69e9c35403075dbf8124fc00b7b6b3"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.132/lightbox-0.1.132-linux-arm64.tar.gz"
      sha256 "deefc132335fbe4cbfd1f18db875c1212ee4a46263760a9be02d6fc4f81a09ba"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.132/lightbox-0.1.132-linux-x86_64.tar.gz"
      sha256 "660a7cbe7547c3adca8af6d35434318af9338ed2e3542a2fe05287ba7b89ce67"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end

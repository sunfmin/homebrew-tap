class Lightbox < Formula
  # audience: agent
  # agent-when: Use when a task changes a screen or renders screenshots for a person to review, works out a product's flows, or acts on their review: `lightbox add` records them, every version of each, by repo and path, and the person's feedback comes back later as a factorium issue; `lightbox review` waits for their review and prints it; `lightbox alignment` says which screens they agree with, before you change one; `lightbox add-text` adds an expectation for them to accept or ignore; `lightbox feedback` and `lightbox done` read and close what the person said.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.128"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.128/lightbox-0.1.128-macos-universal.tar.gz"
    sha256 "30d4c7d1b38b5c15f984484fdac829ef8c77d579aea1d27f99ba9fc8db695da7"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.128/lightbox-0.1.128-linux-arm64.tar.gz"
      sha256 "42b592d31b6106816e2b45cb1d0a2bdd952c6507da07a6710bddfe65a1b5d490"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.128/lightbox-0.1.128-linux-x86_64.tar.gz"
      sha256 "059193983cde015d9ad739715b2e37cfd9fb525569af4811cf902ed3eaa62e1a"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end

class Lightbox < Formula
  # audience: agent
  # agent-when: Use when a task changes a screen or renders screenshots for a person to review, works out a product's flows, or acts on their review: `lightbox add` records them, every version of each, by repo and path, and the person's feedback comes back later as a factorium issue; `lightbox review` waits for their review and prints it; `lightbox alignment` says which screens they agree with, before you change one; `lightbox add-text` adds an expectation for them to accept or ignore; `lightbox feedback` and `lightbox done` read and close what the person said.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.134"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.134/lightbox-0.1.134-macos-universal.tar.gz"
    sha256 "91844f4df7854887ec018fa382773b7d85bea5a40bdca74c309a5af9890307a5"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.134/lightbox-0.1.134-linux-arm64.tar.gz"
      sha256 "c9e16949ef5b0405bbd9a9fd71ce62476befafcb481f7b22ba48dadf9503e2bb"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.134/lightbox-0.1.134-linux-x86_64.tar.gz"
      sha256 "85e3700fcb43d3a32402af8ec06ced3e3c837b9013eb8003c6fdbf1024af1cd6"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end

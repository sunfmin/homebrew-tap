class Lightbox < Formula
  # audience: agent
  # agent-when: Use when a task changes a screen or renders screenshots for a person to review, works out a product's flows, or acts on their review: `lightbox add` records them, every version of each, by repo and path, and the person's feedback comes back later as a factorium issue; `lightbox review` waits for their review and prints it; `lightbox alignment` says which screens they agree with, before you change one; `lightbox add-text` adds an expectation for them to accept or ignore; `lightbox feedback` and `lightbox done` read and close what the person said.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.127"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.127/lightbox-0.1.127-macos-universal.tar.gz"
    sha256 "e349de12fee713172939cba6acd330a6ba0ec962862c89d6be929e6afb04b55d"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.127/lightbox-0.1.127-linux-arm64.tar.gz"
      sha256 "eda4f91a8bbe25e2c639d4a6c493a8968d12ba00c822cf920fb21d068fb31eb8"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.127/lightbox-0.1.127-linux-x86_64.tar.gz"
      sha256 "8c17352348f92f72f64890097341b91b89a1c0def0afbb627784ae1fe0f9fe59"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end

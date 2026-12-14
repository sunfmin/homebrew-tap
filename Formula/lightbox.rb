class Lightbox < Formula
  # audience: agent
  # agent-when: Use when a task changes a screen or renders screenshots for a person to review, works out a product's flows, or acts on their review: `lightbox add` records them, every version of each, by repo and path, and the person's feedback comes back later as a factorium issue; `lightbox review` waits for their review and prints it; `lightbox alignment` says which screens they agree with, before you change one; `lightbox add-text` adds an expectation for them to accept or ignore; `lightbox feedback` and `lightbox done` read and close what the person said.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.123"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.123/lightbox-0.1.123-macos-universal.tar.gz"
    sha256 "dd94b59f6e0e5eb1c36a18e7ffadef13e73687e0a136bae4b91824db0cc1ea32"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.123/lightbox-0.1.123-linux-arm64.tar.gz"
      sha256 "8b2519cfac20fb953c2db3e450edfc936b5db5162df11d61cb63773949d4b364"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.123/lightbox-0.1.123-linux-x86_64.tar.gz"
      sha256 "1dd10fcc1661e393456b8921e69a2aaba1aaa74bf12fdc53d59ccd21b8efa3d3"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end

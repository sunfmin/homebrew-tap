class Lightbox < Formula
  # audience: agent
  # agent-when: Use when a task changes a screen or renders screenshots for a person to review, works out a product's flows, or acts on their review: `lightbox add` records them, every version of each, by repo and path, and the person's feedback comes back later as a factorium issue; `lightbox review` waits for their review and prints it; `lightbox alignment` says which screens they agree with, before you change one; `lightbox add-text` adds an expectation for them to accept or ignore; `lightbox feedback` and `lightbox done` read and close what the person said.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.133"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.133/lightbox-0.1.133-macos-universal.tar.gz"
    sha256 "6a6b859235edaf74aeb00b3f86dde9b4c070ec0a26d36fbfc6380317bb37ec8f"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.133/lightbox-0.1.133-linux-arm64.tar.gz"
      sha256 "655c0a476232df16e4a20a642ca57947d97b3cd17c24669824f198ec4b5e536a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.133/lightbox-0.1.133-linux-x86_64.tar.gz"
      sha256 "f0d63e3b8b0918e40ef2229e09db8cb169c4c87d6637f4116e87b6b13bbe93df"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end

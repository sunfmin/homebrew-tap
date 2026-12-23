class Lightbox < Formula
  # audience: agent
  # agent-when: Use when asked to design, plan, prototype or change a page or screen of an app or site (layout, navigation, a button, a label), or mock up versions of one, before you propose or build; when a task renders screenshots for a person to review, works out a product's flows or acts on their review; or when a gate's screenshots never reach them. `lightbox alignment` says which screens they agree with; `lightbox add` records screenshots, whose feedback comes back as an issue `review` waits for and `feedback` and `done` read and close; `add-text` adds an expectation.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.160"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.160/lightbox-0.1.160-macos-universal.tar.gz"
    sha256 "6cc5b87879640896a5ba4c26b7650958f033611163e748ff65bb4d0a5964caf5"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.160/lightbox-0.1.160-linux-arm64.tar.gz"
      sha256 "55d2fac2a0a4739de0d7150a869372a8eebc89883f64162adf1e3c4a0b0f102f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.160/lightbox-0.1.160-linux-x86_64.tar.gz"
      sha256 "859f0154bb8f8471bc49bf7b84af1a9c0ec5d97f77442fc14e5658cafa046f45"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end

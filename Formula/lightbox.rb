class Lightbox < Formula
  # audience: agent
  # agent-when: Use when asked to design, plan, prototype or change a page or screen of an app or site (layout, navigation, a button, a label), or mock up versions of one, before you propose or build; when a task renders screenshots for a person to review, works out a product's flows or acts on their review; or when a gate's screenshots never reach them. `lightbox alignment` says which screens they agree with; `lightbox add` records screenshots, whose feedback comes back as an issue `review` waits for and `feedback` and `done` read and close; `add-text` adds an expectation.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.157"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.157/lightbox-0.1.157-macos-universal.tar.gz"
    sha256 "001c42112f95fc406a64ffc62dda8801ce00551f4a2d4e92e032a8aac7c947c1"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.157/lightbox-0.1.157-linux-arm64.tar.gz"
      sha256 "88d21c2d0356e786f0e4135ae61cb089ae84b1ab988c90a134043d12853fe614"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.157/lightbox-0.1.157-linux-x86_64.tar.gz"
      sha256 "741afbe90419ec501018293ff95d18dbd930d67e0d746175af2beb4da6a2c7c1"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end

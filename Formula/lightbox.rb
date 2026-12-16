class Lightbox < Formula
  # audience: agent
  # agent-when: Use when asked to design, plan or change a page or screen of an app or website (layout, navigation, a button, a label), before you propose the change; when a task renders screenshots for a person to review, works out a product's flows, or acts on their review; or when screenshots a gate drew never reach them. `lightbox alignment` says which screens they agree with; `lightbox add` records screenshots, feedback comes back as an issue; `lightbox review` waits for it; `lightbox feedback` and `done` read and close it; `lightbox add-text` adds an expectation.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.141"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.141/lightbox-0.1.141-macos-universal.tar.gz"
    sha256 "ecea0acdad71e219fb639203dc9bcef36aa337f5763a6a05a4ee57aa09c6edba"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.141/lightbox-0.1.141-linux-arm64.tar.gz"
      sha256 "fb62375ef8214ea3ba8116eacd7b0bcf41be7a54bf97d8457f9e6365ad156fce"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.141/lightbox-0.1.141-linux-x86_64.tar.gz"
      sha256 "a29c5c93b4d2597ddd295c2574cfb1285fac88ed2278efec777cfacf8ce48bfb"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end

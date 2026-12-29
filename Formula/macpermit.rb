class Macpermit < Formula
  # audience: agent
  # agent-when: Use when a Mac app needs its Accessibility (辅助功能) or Screen Recording (录屏) permission seen, turned on or turned off.
  desc "Turns a Mac app's Accessibility and Screen Recording permissions on or off"
  homepage "https://github.com/sunfmin/macpermit"
  version "0.1.3"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/sunfmin/homebrew-tap/releases/download/macpermit-v0.1.3/macpermit-0.1.3-macos-arm64.tar.gz"
    sha256 "5f93eb2e8b29ab352ccb35cdd3ad1b23157546d071bb5bd760c5d6f91541dd48"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/macpermit/releases/download/v0.1.3/macpermit-0.1.3-linux-arm64.tar.gz"
      sha256 "b31cf37bc53965c9e7030777c3d0ee1d86b0ab86c988d5c5407cee382894a997"
    end
    on_intel do
      url "https://github.com/sunfmin/macpermit/releases/download/v0.1.3/macpermit-0.1.3-linux-x86_64.tar.gz"
      sha256 "279cef493f76f0dd1af58eccbb0e208fc5432b66d964cb750005c1676fb30149"
    end
  end

  def install
    bin.install "macpermit"
  end

  test do
    assert_equal "macpermit #{version}", shell_output("#{bin}/macpermit --version").strip
  end
end

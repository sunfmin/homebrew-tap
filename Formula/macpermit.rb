class Macpermit < Formula
  # audience: agent
  # agent-when: Use when a Mac's owner asks to see, turn on or turn off an app's Accessibility (辅助功能) or Screen Recording (录屏) permission, or a task stops because an app lacks one, instead of clicking through System Settings or touching TCC.db.
  desc "Turns a Mac app's Accessibility and Screen Recording permissions on or off"
  homepage "https://github.com/sunfmin/macpermit"
  version "0.1.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/macpermit-v0.1.0/macpermit-0.1.0-macos-arm64.tar.gz"
    sha256 "21af6759f24c2f98af9cb718f15e9d3ffb4ff194ef06514a1485cd4749744583"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/macpermit/releases/download/v0.1.0/macpermit-0.1.0-linux-arm64.tar.gz"
      sha256 "2b5efe5ce94da80186460af78205be6a64a2b37a03d714c1510f65d894546234"
    end
    on_intel do
      url "https://github.com/sunfmin/macpermit/releases/download/v0.1.0/macpermit-0.1.0-linux-x86_64.tar.gz"
      sha256 "4aa2b69fdd92fa58c3426da87e19717ac72fdd1c367e820cb42281e8f4fbe9cf"
    end
  end

  def install
    bin.install "macpermit"
  end

  test do
    assert_equal "macpermit #{version}", shell_output("#{bin}/macpermit --version").strip
  end
end

class Macpermit < Formula
  # audience: agent
  # agent-when: Use when a Mac's owner asks to see, turn on or turn off an app's Accessibility (辅助功能) or Screen Recording (录屏) permission, or a task stops because an app lacks one, instead of clicking through System Settings or touching TCC.db.
  desc "Turns a Mac app's Accessibility and Screen Recording permissions on or off"
  homepage "https://github.com/sunfmin/macpermit"
  version "0.1.1"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/macpermit-v0.1.1/macpermit-0.1.1-macos-arm64.tar.gz"
    sha256 "f1677e56dc71a44c925c41a1f72f222c88318e6c811f14b38b0632f0d9caa19e"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/macpermit/releases/download/v0.1.1/macpermit-0.1.1-linux-arm64.tar.gz"
      sha256 "1ba6545b36f88473a6a4497e1818b780684140b088dc6335cdd817bb309c3f2e"
    end
    on_intel do
      url "https://github.com/sunfmin/macpermit/releases/download/v0.1.1/macpermit-0.1.1-linux-x86_64.tar.gz"
      sha256 "62294ecc10ff5308603b2faed2149272955437993e5470a213b0ceac0ab13a58"
    end
  end

  def install
    bin.install "macpermit"
  end

  test do
    assert_equal "macpermit #{version}", shell_output("#{bin}/macpermit --version").strip
  end
end

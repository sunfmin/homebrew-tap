class Macpermit < Formula
  # audience: agent
  # agent-when: Use when a Mac app needs its Accessibility (辅助功能) or Screen Recording (录屏) permission seen, turned on or turned off.
  desc "Turns a Mac app's Accessibility and Screen Recording permissions on or off"
  homepage "https://github.com/sunfmin/macpermit"
  version "0.1.2"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/macpermit-v0.1.2/macpermit-0.1.2-macos-arm64.tar.gz"
    sha256 "2bfac26b12023d8b134e02bed0e528edd5b315438ca349b0efbd6e9b7429fd8a"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/macpermit/releases/download/v0.1.2/macpermit-0.1.2-linux-arm64.tar.gz"
      sha256 "403d31575f021e5c354b42fdecbf1c7356d4f8cc4fe055c7cfafc478356cd7ce"
    end
    on_intel do
      url "https://github.com/sunfmin/macpermit/releases/download/v0.1.2/macpermit-0.1.2-linux-x86_64.tar.gz"
      sha256 "35cc11d27987f7f5bf0789488ace38211724d873e45d909275a141cbc2c3523d"
    end
  end

  def install
    bin.install "macpermit"
  end

  test do
    assert_equal "macpermit #{version}", shell_output("#{bin}/macpermit --version").strip
  end
end

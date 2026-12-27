class TideXcode < Formula
  # audience: agent
  # agent-when: Use when creating, upgrading or changing a SwiftUI app for iOS, iPadOS or macOS, or designing its screens.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.238"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.238/tide-xcode-0.1.238-macos-arm64.tar.gz"
    sha256 "0380debc26aa732808f2bc6b2527574466c800948fc888bce56e5ea00b20cd31"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.238/tide-xcode-0.1.238-linux-arm64.tar.gz"
      sha256 "8f1ed3a5d8b25eb5ba8aadd003fcbd0a916b1d419a28f5e27a1d5270aee81711"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.238/tide-xcode-0.1.238-linux-x86_64.tar.gz"
      sha256 "bbdf4d87cdf0121a37791f124686d997f574ad4fd8f747a0756c9ffef2aa715b"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end

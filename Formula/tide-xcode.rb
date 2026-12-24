class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.234"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.234/tide-xcode-0.1.234-macos-arm64.tar.gz"
    sha256 "c1711849ad08b3a109e5caf00dd0fc7777005b03469d4cccd11667e9abd55eda"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.234/tide-xcode-0.1.234-linux-arm64.tar.gz"
      sha256 "d0219c42fabb0508700b94d626caec7094a49708ebc079cb7b0a66874326131a"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.234/tide-xcode-0.1.234-linux-x86_64.tar.gz"
      sha256 "b92a789426c6a71b43e1b390195864ec84dab178300b3e1c9cbb72bdefd89f44"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end

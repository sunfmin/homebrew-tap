class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.192"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.192/tide-xcode-0.1.192-macos-arm64.tar.gz"
    sha256 "2c2ab278069578fc45db7f1ddd73eba5331b9c0582097b3e98f34dcff86bd7c5"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.192/tide-xcode-0.1.192-linux-arm64.tar.gz"
      sha256 "ac4033ba854e48b4b7f0f51898ab6bdedc142a773dd54133ba5a378b98c640a8"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.192/tide-xcode-0.1.192-linux-x86_64.tar.gz"
      sha256 "afd3a51ab53e92bb470b3690dcfb43be0e384d59cf641980139f6cca07ed6958"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end

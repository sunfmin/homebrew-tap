class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.202"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.202/tide-xcode-0.1.202-macos-arm64.tar.gz"
    sha256 "7cf407c12d0b95d4559571b12616388cb4fe86c7ce80e1d2efe4baf497826c5f"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.202/tide-xcode-0.1.202-linux-arm64.tar.gz"
      sha256 "77cda8d598333c5fc574a073c2134db3caaba5464219b7ae5a5a8546d162f063"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.202/tide-xcode-0.1.202-linux-x86_64.tar.gz"
      sha256 "86469623078140f2c5e6457cf1cbd9b3d201abad037693f9875fac69ba439f21"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end

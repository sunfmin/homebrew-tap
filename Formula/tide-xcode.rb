class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.217"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.217/tide-xcode-0.1.217-macos-arm64.tar.gz"
    sha256 "1e794e563248d6fbd28537f6af7bd46dace1c5beb91c30a1da329d88142fb0b0"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.217/tide-xcode-0.1.217-linux-arm64.tar.gz"
      sha256 "ad6b478c13f9d00263407031091a112a6c7ce66aa2285b4c42e395a30359a384"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.217/tide-xcode-0.1.217-linux-x86_64.tar.gz"
      sha256 "6f0fe33aa7c66d73305c6b2f1a75099ca7470ef01816c81e7fed5e33c23e50d5"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end

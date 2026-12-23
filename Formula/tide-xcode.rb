class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.206"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.206/tide-xcode-0.1.206-macos-arm64.tar.gz"
    sha256 "6a851edf9213e5f57aa41c44af050650e4bade6284f48e3552664ac22294fbc1"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.206/tide-xcode-0.1.206-linux-arm64.tar.gz"
      sha256 "7fcbf65b2b3ce0e471469f7df1558f6586eab9767c49b1fa86d9c3ca3ced6deb"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.206/tide-xcode-0.1.206-linux-x86_64.tar.gz"
      sha256 "9153063a3fcfc9c552a71cb53ab4a848b9dc7642e621854a091ea563f933d26e"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end

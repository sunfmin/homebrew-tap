class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.226"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.226/tide-xcode-0.1.226-macos-arm64.tar.gz"
    sha256 "d81a6ced7429804e0b610706148c308c2fbc02d91e2af4650b4b93a4f5cf60bb"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.226/tide-xcode-0.1.226-linux-arm64.tar.gz"
      sha256 "b97a182b1b5dba788f971831ca4dd904561a149f2afb2ffc81256c6cd07d16f3"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.226/tide-xcode-0.1.226-linux-x86_64.tar.gz"
      sha256 "2496c4799173df399c395d4c9fc3d5a1ba89fc25456e8014e8508eb303d195e5"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end

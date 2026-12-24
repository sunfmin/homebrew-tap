class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.233"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.233/tide-xcode-0.1.233-macos-arm64.tar.gz"
    sha256 "0ed1d4dcac0d15e534c3e23dc6dbef635480cdab22d9e78324c744d4e2370c0e"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.233/tide-xcode-0.1.233-linux-arm64.tar.gz"
      sha256 "4d86b6bfa37bf3f6757ab8a01606ffeda8d8f0d43bdd153687241c77963f398a"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.233/tide-xcode-0.1.233-linux-x86_64.tar.gz"
      sha256 "a1992c6aa471275b543ee4d523f7f25c0ea237ca1892deee3267d2493731e06f"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end

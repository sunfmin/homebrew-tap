class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.221"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.221/tide-xcode-0.1.221-macos-arm64.tar.gz"
    sha256 "5002f301d81eb83d60ebf36e77248230a70a45d6d83f2487e74fc35bc4930083"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.221/tide-xcode-0.1.221-linux-arm64.tar.gz"
      sha256 "cd4b3b365399abb0464c29388fc82a70b43a56d26e18299c73276ba9acb381ee"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.221/tide-xcode-0.1.221-linux-x86_64.tar.gz"
      sha256 "09fa599893f1a7014eb59412e8b5d112b2e4dba1552d9e3160a5c39b393088ce"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end

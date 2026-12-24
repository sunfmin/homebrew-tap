class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.237"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.237/tide-xcode-0.1.237-macos-arm64.tar.gz"
    sha256 "78cba29b35040395e24265303cde84c5f7914b24367efe412f4fa58df5a0278d"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.237/tide-xcode-0.1.237-linux-arm64.tar.gz"
      sha256 "f2cec9cbb2ba40cb6551405c7aa9090b5e79ae1d2ee1ea0de03fd9c45e70fd3f"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.237/tide-xcode-0.1.237-linux-x86_64.tar.gz"
      sha256 "c644fbbc3b5d262fd0f5547cb5fa2456f2464b0122efbf84ace3edcf9b8dba4e"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end

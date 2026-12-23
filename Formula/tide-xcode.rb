class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.207"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.207/tide-xcode-0.1.207-macos-arm64.tar.gz"
    sha256 "a61206692b48a51e8de949af8bb1338124bc2b85703a7b73aaa603fb5c0f76c8"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.207/tide-xcode-0.1.207-linux-arm64.tar.gz"
      sha256 "5fb50a3159a542bccc7a983049dc12b6e9bcd13f1f2d10647815f179dcbcc94f"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.207/tide-xcode-0.1.207-linux-x86_64.tar.gz"
      sha256 "3225390abb9b6c0029f58710a15fb728a26d7655bf860252822e30ac6f4ecc8d"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end

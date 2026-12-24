class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.236"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.236/tide-xcode-0.1.236-macos-arm64.tar.gz"
    sha256 "d959c8810f8f0ccd78cd49a326a40c218a6406f262eef38714cebb2cec1b0de3"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.236/tide-xcode-0.1.236-linux-arm64.tar.gz"
      sha256 "36b7bdf0cb811a8f1f80913a1cc3ad83a803af1ecfe94763a505608ef63cc7d1"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.236/tide-xcode-0.1.236-linux-x86_64.tar.gz"
      sha256 "78c204764c6138002d9d419291cf89872d367a92c942b2761d8c12ed01b39aa1"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end

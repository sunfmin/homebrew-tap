class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.228"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.228/tide-xcode-0.1.228-macos-arm64.tar.gz"
    sha256 "616cd5d83c2c647cbe58bb892b86f7ee60147f92d66b205a79b52edbce7a708b"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.228/tide-xcode-0.1.228-linux-arm64.tar.gz"
      sha256 "33cec960d1a07aae02090f3da3048f1aae544e05e564c52afb482c20ba99e595"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.228/tide-xcode-0.1.228-linux-x86_64.tar.gz"
      sha256 "bbfd0ebc4afedf3076a738ba662a9e38c8b8b24d9b79705607143454163b46bf"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end

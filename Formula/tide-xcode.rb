class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.235"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.235/tide-xcode-0.1.235-macos-arm64.tar.gz"
    sha256 "12befdc9fe96d7cced51a19082afa9394ccb00935fe430a38b8e3a8f287de915"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.235/tide-xcode-0.1.235-linux-arm64.tar.gz"
      sha256 "ce80a2efeeb1738fa03e9fe4a83e2598cd6d7748170cacfd2fb9960ab5a79dd4"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.235/tide-xcode-0.1.235-linux-x86_64.tar.gz"
      sha256 "694ac0ac01d55468c78f73eaff5eb0eae9dba613ff74f9fa1660936e4ca4be12"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end

class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.205"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.205/tide-xcode-0.1.205-macos-arm64.tar.gz"
    sha256 "129dda73a7b8fdf80371fd1fdaada48454a2150c5087a1bd21c444978b912b31"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.205/tide-xcode-0.1.205-linux-arm64.tar.gz"
      sha256 "9d000bca4b323c8f754a1213d4bb17bc8c5f8533b7aa0b0decb3377ee8642908"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.205/tide-xcode-0.1.205-linux-x86_64.tar.gz"
      sha256 "cfd33be0619935e6a5332ab88f2104ce4809ff4c7c5c71293d5402456ccf8879"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end

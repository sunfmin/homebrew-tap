class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.218"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.218/tide-xcode-0.1.218-macos-arm64.tar.gz"
    sha256 "774db19341b7f8bf0c4677c5b620f5403d64db473bbb88f2ad0da2d955d852a3"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.218/tide-xcode-0.1.218-linux-arm64.tar.gz"
      sha256 "9e245a38e09bab42ee746622f2fcde46ded58eded81b63e7f1e2f8f80edd365a"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.218/tide-xcode-0.1.218-linux-x86_64.tar.gz"
      sha256 "4dd5f0b419a6af7abfad0ab48c6901ad09b390398a9f0b9a58cc47abc0b3d5ef"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end

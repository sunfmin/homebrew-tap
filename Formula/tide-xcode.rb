class TideXcode < Formula
  # audience: agent
  # agent-when: Use when creating, upgrading or changing a SwiftUI app for iOS, iPadOS or macOS, or designing its screens.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.239"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.239/tide-xcode-0.1.239-macos-arm64.tar.gz"
    sha256 "8087addf9a794c9fe7cea899de325f1fdcc22911b0575560f17a3a9c0a0013be"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.239/tide-xcode-0.1.239-linux-arm64.tar.gz"
      sha256 "0149d0fd6b4ed8f1a6974c86a5dc18d44a0416f4581e8c5333a7c0f4667954a0"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.239/tide-xcode-0.1.239-linux-x86_64.tar.gz"
      sha256 "e84d69f17c0a1eff77176463d4f2dfda979db936f298a494077769ebf7c9b2a6"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end

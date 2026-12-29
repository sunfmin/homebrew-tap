class Slimfit < Formula
  # audience: agent
  # agent-when: Use when keeping code small or tests few and fast, speeding up a slow gate, or when `slimfit check` fails.
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  version "0.1.266"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.266/slimfit-0.1.266-macos-universal.tar.gz"
    sha256 "02d59d96ab7c7b6bc7e1f15cc0df8b60482be6b1287a3a90a53f739f364ab0f0"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.266/slimfit-0.1.266-linux-arm64.tar.gz"
      sha256 "7be4513ce1180d7b14858687f3db3a0715ac3e39c7ee95219923e2630ac5818f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.266/slimfit-0.1.266-linux-x86_64.tar.gz"
      sha256 "0b1678fc6f3f6becb3cdb2790542ed078b21fa47cdb8c20e9d2c77119a4edfaa"
    end
  end

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end

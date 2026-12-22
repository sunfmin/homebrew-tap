class Slimfit < Formula
  # audience: agent
  # agent-when: Use when a task asks to keep a codebase small or its tests few, fast and strong, i.e. to run or fix `slimfit check`, take the next task from `slimfit next`, ratchet a baseline, pick or record mutants of a change, record a change's growth, or set slimfit up on a repo or a host.
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  version "0.1.243"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.243/slimfit-0.1.243-macos-universal.tar.gz"
    sha256 "5bf30ca76e50775b6c7a1e99d85135a033028b8de5039d1f7dc716df1569db19"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.243/slimfit-0.1.243-linux-arm64.tar.gz"
      sha256 "b9c1203094575a9376de9791b6ffde0e23048bba50aa9458dd2145cef8ff07b1"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.243/slimfit-0.1.243-linux-x86_64.tar.gz"
      sha256 "cedf0899720ccef9105c9afe304807037fab9e3b0a4f672421029d4f971562a2"
    end
  end

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end

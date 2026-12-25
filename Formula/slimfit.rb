class Slimfit < Formula
  # audience: agent
  # agent-when: Use when a task asks to keep a codebase small or its tests few, fast and strong, i.e. to run or fix `slimfit check`, take the next task from `slimfit next`, ratchet a baseline, pick or record mutants of a change, record a change's growth, or set slimfit up on a repo or a host.
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  version "0.1.258"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.258/slimfit-0.1.258-macos-universal.tar.gz"
    sha256 "6bd6c6aebd35517d2a09d9e058a206a860da6254cea2f48b1de4e1794e909c6e"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.258/slimfit-0.1.258-linux-arm64.tar.gz"
      sha256 "57ad9409096a08259fe045f3c3de5e61ba26c7f91d4fb3d09621f3ecf901b0d9"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.258/slimfit-0.1.258-linux-x86_64.tar.gz"
      sha256 "5d7284422336fa1b600bcd91f80e7a3cfcf41b16007c4537dd98ee82f47c1df9"
    end
  end

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end

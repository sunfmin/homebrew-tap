class Slimfit < Formula
  # audience: agent
  # agent-when: Use when a task asks to keep a codebase small or its tests few, fast and strong, i.e. to run or fix `slimfit check`, take the next task from `slimfit next`, ratchet a baseline, pick or record mutants of a change, record a change's growth, or set slimfit up on a repo or a host.
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  version "0.1.240"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.240/slimfit-0.1.240-macos-universal.tar.gz"
    sha256 "cbe4f011e56197ac5aed26384c8013235656040a37ee80a502cb44a57a5e3f91"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.240/slimfit-0.1.240-linux-arm64.tar.gz"
      sha256 "dfaf660ca7f0d37f874787d667343282c28d8615ba1caf130f7f53435461d08c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.240/slimfit-0.1.240-linux-x86_64.tar.gz"
      sha256 "320f94326a21be05c5aaa2549d1a5fb96861b2f3e0f91773fbfee5463b7e3c59"
    end
  end

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end

class Slimfit < Formula
  # audience: agent
  # agent-when: Use when a task asks to keep a codebase small or its tests few, fast and strong, i.e. to run or fix `slimfit check`, take the next task from `slimfit next`, ratchet a baseline, pick or record mutants of a change, record a change's growth, or set slimfit up on a repo or a host.
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.221/slimfit-0.1.221-macos-universal.tar.gz"
  sha256 "e3f2e0200923752f929cd95278fa6585aaeadf4c013b9b3bbdf5fd2a75ff3e2b"
  version "0.1.221"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end

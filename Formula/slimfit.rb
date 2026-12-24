class Slimfit < Formula
  # audience: agent
  # agent-when: Use when a task asks to keep a codebase small or its tests few, fast and strong, i.e. to run or fix `slimfit check`, take the next task from `slimfit next`, ratchet a baseline, pick or record mutants of a change, record a change's growth, or set slimfit up on a repo or a host.
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  version "0.1.254"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.254/slimfit-0.1.254-macos-universal.tar.gz"
    sha256 "4b613eb2695f79fb1e43e9cab5053a41473ef134535b303e20f66539a8e64a99"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.254/slimfit-0.1.254-linux-arm64.tar.gz"
      sha256 "5d3ae8d069022d3b0ad3e10f45d8be09f618edca0566781865ca3a9aaec92094"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.254/slimfit-0.1.254-linux-x86_64.tar.gz"
      sha256 "72457e9e63c7cc61624145befef5e367453d9a84f394a783002e30d6b91a612c"
    end
  end

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end

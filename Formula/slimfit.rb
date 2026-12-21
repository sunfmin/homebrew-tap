class Slimfit < Formula
  # audience: agent
  # agent-when: Use when a task asks to keep a codebase small or its tests few, fast and strong, i.e. to run or fix `slimfit check`, take the next task from `slimfit next`, ratchet a baseline, pick or record mutants of a change, record a change's growth, or set slimfit up on a repo or a host.
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  version "0.1.239"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.239/slimfit-0.1.239-macos-universal.tar.gz"
    sha256 "cb2db7a802212a80b4418b2703b51c2bdc6b91125fc87c8f293104e42859d85e"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.239/slimfit-0.1.239-linux-arm64.tar.gz"
      sha256 "78137a37e40331dfc6f4fc2b79bf238ef00ff85406ce40afca15964eb174df2d"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.239/slimfit-0.1.239-linux-x86_64.tar.gz"
      sha256 "6bbaaa58b80b19418f4e2b1ae1ed2964f13f17ab8fd76bfaf1fa295f8324766e"
    end
  end

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end

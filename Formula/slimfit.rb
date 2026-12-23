class Slimfit < Formula
  # audience: agent
  # agent-when: Use when a task asks to keep a codebase small or its tests few, fast and strong, i.e. to run or fix `slimfit check`, take the next task from `slimfit next`, ratchet a baseline, pick or record mutants of a change, record a change's growth, or set slimfit up on a repo or a host.
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  version "0.1.245"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.245/slimfit-0.1.245-macos-universal.tar.gz"
    sha256 "506f1b4d9f73d0529834cd6ac764d62c6d37e0df5629cf70c1e7e1ecf660443a"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.245/slimfit-0.1.245-linux-arm64.tar.gz"
      sha256 "ab7f529c1975e08186d8e881fdb478d49b37b681d1b6b504b82a46b9f2375a49"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.245/slimfit-0.1.245-linux-x86_64.tar.gz"
      sha256 "6ef72ecae968d9511c11a707e7d2532190d0b31d10fc3ff05092e94e4cae5384"
    end
  end

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end

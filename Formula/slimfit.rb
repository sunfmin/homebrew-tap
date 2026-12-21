class Slimfit < Formula
  # audience: agent
  # agent-when: Use when a task asks to keep a codebase small or its tests few, fast and strong, i.e. to run or fix `slimfit check`, take the next task from `slimfit next`, ratchet a baseline, pick or record mutants of a change, record a change's growth, or set slimfit up on a repo or a host.
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  version "0.1.237"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.237/slimfit-0.1.237-macos-universal.tar.gz"
    sha256 "7f34b39845e62cd5ee33df42916339973c0c5f2896f4ba5ee13a449a4e3ce983"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.237/slimfit-0.1.237-linux-arm64.tar.gz"
      sha256 "a95efa5fd5de549c492a7cb43ceb81e459c28e5a4dbbb81f2439ab84ed9bf1bf"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.237/slimfit-0.1.237-linux-x86_64.tar.gz"
      sha256 "502959851938049712ff0357170e9d543d96add1e2f6382047b7ed7801ae76b3"
    end
  end

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end

class Slimfit < Formula
  # audience: agent
  # agent-when: Use when a task asks to keep a codebase small or its tests few, fast and strong, i.e. to run or fix `slimfit check`, take the next task from `slimfit next`, ratchet a baseline, pick or record mutants of a change, record a change's growth, or set slimfit up on a repo or a host.
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  version "0.1.259"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.259/slimfit-0.1.259-macos-universal.tar.gz"
    sha256 "04ab3002d812e8ae72fd0666e5e946c38133b1185af51ee4109068419a3742e7"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.259/slimfit-0.1.259-linux-arm64.tar.gz"
      sha256 "aea39bc5d5227ab5a06c0f48a46547024fcdfe287e8b44bd744c2f5d331fe9ec"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.259/slimfit-0.1.259-linux-x86_64.tar.gz"
      sha256 "8621a5462f87fa37130f2d8bdf97cb81263a3709b2fa9b5b86cc6654678b97e6"
    end
  end

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end

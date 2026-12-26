class Slimfit < Formula
  # audience: agent
  # agent-when: Use when asked to keep a codebase small or its tests few, fast and strong, speed up a slow gate by reusing builds without skipping tests, understand or change `slimfit.toml`, run or fix `slimfit check`, take the next task from `slimfit next`, ratchet a baseline, pick or record mutants of a change, record a change's growth, or set up slimfit on a repo or host.
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  version "0.1.262"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.262/slimfit-0.1.262-macos-universal.tar.gz"
    sha256 "257f711dea286767f975f2dc50e8252fb90c78c33dd1474f4eac399348139efa"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.262/slimfit-0.1.262-linux-arm64.tar.gz"
      sha256 "4339895169b159a825fd67ec3d1a5c4b23d6495b7a11589575befe56289025e8"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.262/slimfit-0.1.262-linux-x86_64.tar.gz"
      sha256 "00beb03cade8acf30b22e541ae92bf841375a6863c8ecff41124c151d3165cad"
    end
  end

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end

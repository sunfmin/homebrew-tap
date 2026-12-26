class Slimfit < Formula
  # audience: agent
  # agent-when: Use when asked to keep a codebase small or its tests few, fast and strong, speed up a slow gate by reusing builds without skipping tests, understand or change `slimfit.toml`, run or fix `slimfit check`, take the next task from `slimfit next`, ratchet a baseline, pick or record mutants of a change, record a change's growth, or set up slimfit on a repo or host.
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  version "0.1.261"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.261/slimfit-0.1.261-macos-universal.tar.gz"
    sha256 "75363f0f979a49f0099267b1739b642de517af762ec9df8cedbac717aa00d183"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.261/slimfit-0.1.261-linux-arm64.tar.gz"
      sha256 "819f92bca3bf229e246f5fdf3115fa3a73982842584485ca2558317cfad5e4d5"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.261/slimfit-0.1.261-linux-x86_64.tar.gz"
      sha256 "24885d69a69ed61ebd99a82bdd971ceefcb787aefbb618fe18ebe25a98b78d63"
    end
  end

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end

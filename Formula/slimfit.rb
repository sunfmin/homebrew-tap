class Slimfit < Formula
  # audience: agent
  # agent-when: Use when a task asks to keep a codebase small or its tests few, fast and strong, i.e. to run or fix `slimfit check`, take the next task from `slimfit next`, ratchet a baseline, pick or record mutants of a change, record a change's growth, or set slimfit up on a repo or a host.
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  version "0.1.242"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.242/slimfit-0.1.242-macos-universal.tar.gz"
    sha256 "f59d09f5f7e15bdd92a3bbe3ba11abd6850469782336ee0f49849d48a6730f18"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.242/slimfit-0.1.242-linux-arm64.tar.gz"
      sha256 "d43d159aa5d0e451691de48381fc080fb0e0246e5322080a09968e635682c8f7"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.242/slimfit-0.1.242-linux-x86_64.tar.gz"
      sha256 "6dca8c11010d5ee348732e4a9761f0fe3c1679415a2c28b4bbb1557302864dfd"
    end
  end

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end

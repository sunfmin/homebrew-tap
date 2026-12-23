class Slimfit < Formula
  # audience: agent
  # agent-when: Use when a task asks to keep a codebase small or its tests few, fast and strong, i.e. to run or fix `slimfit check`, take the next task from `slimfit next`, ratchet a baseline, pick or record mutants of a change, record a change's growth, or set slimfit up on a repo or a host.
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  version "0.1.247"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.247/slimfit-0.1.247-macos-universal.tar.gz"
    sha256 "20dd602e814f07f9d8d220993b03de209616403e96a44f9433e8500b30adf8bf"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.247/slimfit-0.1.247-linux-arm64.tar.gz"
      sha256 "5a3e04f4c5b9979770be066ad2ffb407d86899c6d3bcd77c52c0e2afcbe01785"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.247/slimfit-0.1.247-linux-x86_64.tar.gz"
      sha256 "3915192ad77491a49e32343779f50613d34c97462aec4209ca22b21b92f52ce1"
    end
  end

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end

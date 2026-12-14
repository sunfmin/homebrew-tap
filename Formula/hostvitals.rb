class Hostvitals < Formula
  # audience: agent
  # agent-when: Use when asked what is using a Mac's CPU, memory, disk, network or battery, why the Mac is slow, hot or its fans loud, or to profile a process ("profile PID"). Observes them read-only; not for downloads, speed tests or disk-space cleanup.
  desc "Reads a Mac's CPU, memory, disk and process health without changing anything"
  homepage "https://github.com/sunfmin/hostvitals"
  version "0.1.15"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.15/hostvitals-0.1.15-macos-arm64.tar.gz"
    sha256 "61e4e0a7641258159710b87f76f39c07b231a67425760d72c6e6da9cff00b9a1"
  end
  on_intel do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.15/hostvitals-0.1.15-macos-x86_64.tar.gz"
    sha256 "bf1adf1151ee0fc7ebfd50278259ad6537031bce22ed93a8634c37c1d9189367"
  end

  def install
    bin.install "hostvitals"
  end

  def caveats
    <<~EOS
      Some measurements need root and are skipped without it.
      hostvitals never runs sudo itself; skipped measurements name the command
      you can choose to run. Start with `hostvitals --help`, then
      `hostvitals doctor` to check this Mac's observation capabilities.
    EOS
  end

  test do
    assert_equal "hostvitals #{version}", shell_output("#{bin}/hostvitals --version").strip
  end
end

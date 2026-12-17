class Hostvitals < Formula
  # audience: agent
  # agent-when: Use when asked what is using a Mac's CPU, memory, disk, network or battery, why the Mac is slow, hot or its fans loud, or to profile a process ("profile PID"). Observes them read-only; not for downloads, speed tests or disk-space cleanup.
  desc "Reads a Mac's CPU, memory, disk and process health without changing anything"
  homepage "https://github.com/sunfmin/hostvitals"
  version "0.1.27"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.27/hostvitals-0.1.27-macos-arm64.tar.gz"
    sha256 "1d72b354b6dea4a715ca64664241ef16767015fd821b61264a56cd0b47917cc2"
  end
  on_intel do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.27/hostvitals-0.1.27-macos-x86_64.tar.gz"
    sha256 "d4d77ba80ce1efaa0503d9329a9d4725c628051b28fd58312e39a9ccfdbad82d"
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

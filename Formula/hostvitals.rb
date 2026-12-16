class Hostvitals < Formula
  # audience: agent
  # agent-when: Use when asked what is using a Mac's CPU, memory, disk, network or battery, why the Mac is slow, hot or its fans loud, or to profile a process ("profile PID"). Observes them read-only; not for downloads, speed tests or disk-space cleanup.
  desc "Reads a Mac's CPU, memory, disk and process health without changing anything"
  homepage "https://github.com/sunfmin/hostvitals"
  version "0.1.22"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.22/hostvitals-0.1.22-macos-arm64.tar.gz"
    sha256 "f3b19089012e37951cfa80336c65075cde77c7610d40fcff947ffea7d37077af"
  end
  on_intel do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.22/hostvitals-0.1.22-macos-x86_64.tar.gz"
    sha256 "65778a380e5a2c733a33946fee06d3f0f0d764abd17810dc493f5c4cf28ee338"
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

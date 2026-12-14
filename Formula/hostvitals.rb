class Hostvitals < Formula
  # audience: agent
  # agent-when: Use when asked what is using a Mac's CPU, memory, disk, network or battery, why the Mac is slow, hot or its fans loud, or to profile a process ("profile PID"). Observes them read-only; not for downloads, speed tests or disk-space cleanup.
  desc "Reads a Mac's CPU, memory, disk and process health without changing anything"
  homepage "https://github.com/sunfmin/hostvitals"
  version "0.1.10"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.10/hostvitals-0.1.10-macos-arm64.tar.gz"
    sha256 "3ad1d1c687df4d2a88b3e6279b9ef6c675717a7e6cc1379de7b082b0d3f54da0"
  end
  on_intel do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.10/hostvitals-0.1.10-macos-x86_64.tar.gz"
    sha256 "cb68645384a87ff9b3856af3966e37d90e2b2312e15ff9d41b2b6bc3494a8121"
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

class Hostvitals < Formula
  # audience: agent
  # agent-when: Use when asked what is using a Mac's CPU, memory, disk, network or battery, why the Mac is slow, hot or its fans loud, or to profile a process ("profile PID"). Observes them read-only; not for downloads, speed tests or disk-space cleanup.
  desc "Reads a Mac's CPU, memory, disk and process health without changing anything"
  homepage "https://github.com/sunfmin/hostvitals"
  version "0.1.36"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.36/hostvitals-0.1.36-macos-arm64.tar.gz"
    sha256 "5910f5ceb045b7749e64adb1e25c1f80aaed6a7e56431b36faaa85ed5c767e86"
  end
  on_intel do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.36/hostvitals-0.1.36-macos-x86_64.tar.gz"
    sha256 "5e58c052cde32ee1139aae1138efe72604aa1f4e78286c990f7282991aa2ea13"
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

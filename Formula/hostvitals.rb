class Hostvitals < Formula
  # audience: agent
  # agent-when: Use when asked what is using a Mac's CPU, memory, disk, network or battery, why the Mac is slow, hot or its fans loud, or to profile a process ("profile PID"). Observes them read-only; not for downloads, speed tests or disk-space cleanup.
  desc "Reads a Mac's CPU, memory, disk and process health without changing anything"
  homepage "https://github.com/sunfmin/hostvitals"
  version "0.1.17"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.17/hostvitals-0.1.17-macos-arm64.tar.gz"
    sha256 "8b03ff4779084b8e22d70d26180ae1f5886ba4317300d2027dc56c5b8efbcc85"
  end
  on_intel do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.17/hostvitals-0.1.17-macos-x86_64.tar.gz"
    sha256 "ca95f991390ad1b0f42c109fc097f3f63c885673cf711ec33268a30794e5c3f5"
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

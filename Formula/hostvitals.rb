class Hostvitals < Formula
  # audience: agent
  # agent-when: Use when asked what is using a Mac's CPU, memory, disk, network or battery, why the Mac is slow, hot or its fans loud, or to profile a process ("profile PID"). Observes them read-only; not for downloads, speed tests or disk-space cleanup.
  desc "Reads a Mac's CPU, memory, disk and process health without changing anything"
  homepage "https://github.com/sunfmin/hostvitals"
  version "0.1.25"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.25/hostvitals-0.1.25-macos-arm64.tar.gz"
    sha256 "c0ffbe6ea598980023110e48d2ce3fd4de79b4206d94c314c52771659b950fbe"
  end
  on_intel do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.25/hostvitals-0.1.25-macos-x86_64.tar.gz"
    sha256 "5e7978b5aca8b8e9f785fa4508b77ffd867463ebe23911ceeab30dae964a478b"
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

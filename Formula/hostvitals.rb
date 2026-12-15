class Hostvitals < Formula
  # audience: agent
  # agent-when: Use when asked what is using a Mac's CPU, memory, disk, network or battery, why the Mac is slow, hot or its fans loud, or to profile a process ("profile PID"). Observes them read-only; not for downloads, speed tests or disk-space cleanup.
  desc "Reads a Mac's CPU, memory, disk and process health without changing anything"
  homepage "https://github.com/sunfmin/hostvitals"
  version "0.1.16"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.16/hostvitals-0.1.16-macos-arm64.tar.gz"
    sha256 "a3cea6f097ef027534cd2775879fd3f60ab13d6dafbaf85e086b2d2daf8ebcc9"
  end
  on_intel do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.16/hostvitals-0.1.16-macos-x86_64.tar.gz"
    sha256 "67bcccb7572d84a20d20d10cc510a5b6d175519d701c05751dd2f98e74a03857"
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

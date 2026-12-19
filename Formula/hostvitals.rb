class Hostvitals < Formula
  # audience: agent
  # agent-when: Use when asked what is using a Mac's CPU, memory, disk, network or battery, why the Mac is slow, hot or its fans loud, or to profile a process ("profile PID"). Observes them read-only; not for downloads, speed tests or disk-space cleanup.
  desc "Reads a Mac's CPU, memory, disk and process health without changing anything"
  homepage "https://github.com/sunfmin/hostvitals"
  version "0.1.31"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.31/hostvitals-0.1.31-macos-arm64.tar.gz"
    sha256 "f3249a66a7f58ade1990e8bf4f9c4db241a8d9b64acb4ee7fb1181f774627eb9"
  end
  on_intel do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.31/hostvitals-0.1.31-macos-x86_64.tar.gz"
    sha256 "f12416f5d64b74a6f629a8c67d0e93a076105b74e8da3fa42dd670d4c3e139ca"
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

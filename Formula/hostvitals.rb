class Hostvitals < Formula
  # audience: agent
  # agent-when: Use when asked what is using a Mac's CPU, memory, disk, network or battery, why the Mac is slow, hot or its fans loud, or to profile a process ("profile PID"). Observes them read-only; not for downloads, speed tests or disk-space cleanup.
  desc "Reads a Mac's CPU, memory, disk and process health without changing anything"
  homepage "https://github.com/sunfmin/hostvitals"
  version "0.1.12"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.12/hostvitals-0.1.12-macos-arm64.tar.gz"
    sha256 "cb1a65d84d1c8e508e1b6955ffba502953a305f14fd63781cfacdcfe22dc2932"
  end
  on_intel do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.12/hostvitals-0.1.12-macos-x86_64.tar.gz"
    sha256 "3b24b3505a0b228aa959fef1ecf41de4020cc94779b527d854ba9080979098ed"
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

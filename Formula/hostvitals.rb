class Hostvitals < Formula
  # audience: agent
  # agent-when: Use when asked what is using a Mac's CPU, memory, disk, network or battery, why the Mac is slow, hot or its fans loud, or to profile a process ("profile PID"). Observes them read-only; not for downloads, speed tests or disk-space cleanup.
  desc "Reads a Mac's CPU, memory, disk and process health without changing anything"
  homepage "https://github.com/sunfmin/hostvitals"
  version "0.1.26"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.26/hostvitals-0.1.26-macos-arm64.tar.gz"
    sha256 "055cd8b73cd6f49fb6ec952d2c4dd2cfd1c25d68769c4b889774fda27a96ccff"
  end
  on_intel do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.26/hostvitals-0.1.26-macos-x86_64.tar.gz"
    sha256 "6322fa9b99ea2cc48e7efee06df33d23f7dd5b4880c37b1d94eeb4b1ef008968"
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

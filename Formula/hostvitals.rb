class Hostvitals < Formula
  # audience: agent
  # agent-when: Use when asked what is using a Mac's CPU, memory, disk, network or battery, why the Mac is slow, hot or its fans loud, or to profile a process ("profile PID"). Observes them read-only; not for downloads, speed tests or disk-space cleanup.
  desc "Reads a Mac's CPU, memory, disk and process health without changing anything"
  homepage "https://github.com/sunfmin/hostvitals"
  version "0.1.40"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.40/hostvitals-0.1.40-macos-arm64.tar.gz"
    sha256 "03b9f08b55f5326bb899c15fc4593a8bd937ad78c229a5cbd2fdaf11c471e8fd"
  end
  on_intel do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.40/hostvitals-0.1.40-macos-x86_64.tar.gz"
    sha256 "74be691cbf0eeb3cb7b9a72c03884881e41c20d030d0d53e2d2db9cc21ccb6e8"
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

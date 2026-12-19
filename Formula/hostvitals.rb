class Hostvitals < Formula
  # audience: agent
  # agent-when: Use when asked what is using a Mac's CPU, memory, disk, network or battery, why the Mac is slow, hot or its fans loud, or to profile a process ("profile PID"). Observes them read-only; not for downloads, speed tests or disk-space cleanup.
  desc "Reads a Mac's CPU, memory, disk and process health without changing anything"
  homepage "https://github.com/sunfmin/hostvitals"
  version "0.1.32"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.32/hostvitals-0.1.32-macos-arm64.tar.gz"
    sha256 "a9dd835c9dec7d4de22d2df6e59cfca4d0e7213be469745d34435a7f64deff63"
  end
  on_intel do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.32/hostvitals-0.1.32-macos-x86_64.tar.gz"
    sha256 "1e475db739a94ba52dc18b3cf5c621edc52e60bc13cbbd99d2ea44b08c9bea7c"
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

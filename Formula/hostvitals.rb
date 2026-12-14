class Hostvitals < Formula
  # audience: agent
  # agent-when: Use when asked what is using a Mac's CPU, memory, disk, network or battery, why the Mac is slow, hot or its fans loud, or to profile a process ("profile PID"). Observes them read-only; not for downloads, speed tests or disk-space cleanup.
  desc "Reads a Mac's CPU, memory, disk and process health without changing anything"
  homepage "https://github.com/sunfmin/hostvitals"
  version "0.1.11"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.11/hostvitals-0.1.11-macos-arm64.tar.gz"
    sha256 "e8ed5e16cbe85550dd65836aa6f778e0080e8ec40dff41da073b54b4181c698d"
  end
  on_intel do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.11/hostvitals-0.1.11-macos-x86_64.tar.gz"
    sha256 "097f6e422f57bf0798dda747bff575af070334475619f96122c203e46aea2896"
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

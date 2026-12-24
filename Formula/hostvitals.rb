class Hostvitals < Formula
  # audience: agent
  # agent-when: Use when asked what is using a Mac's CPU, memory, disk, network or battery, why the Mac is slow, hot or its fans loud, or to profile a process ("profile PID"). Observes them read-only; not for downloads, speed tests or disk-space cleanup.
  desc "Reads a Mac's CPU, memory, disk and process health without changing anything"
  homepage "https://github.com/sunfmin/hostvitals"
  version "0.1.39"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.39/hostvitals-0.1.39-macos-arm64.tar.gz"
    sha256 "b5a4f02075c3f344062ab4854dbf264bd85be8072e17d9439acefbb52d72fde7"
  end
  on_intel do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.39/hostvitals-0.1.39-macos-x86_64.tar.gz"
    sha256 "0756e260e7d47aeb857ed3a95a1254259eed6543929c54726f2e1c133635ca71"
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

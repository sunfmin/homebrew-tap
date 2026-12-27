class Hostvitals < Formula
  # audience: agent
  # agent-when: Use when a Mac is slow, hot or loud, or to see what uses its CPU, memory, disk, network or battery, or profile a process.
  desc "Reads a Mac's CPU, memory, disk and process health without changing anything"
  homepage "https://github.com/sunfmin/hostvitals"
  version "0.1.42"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.42/hostvitals-0.1.42-macos-arm64.tar.gz"
    sha256 "f3cb5bc8cdff2fcad109d557c259902e2b8123c351b80dd98d4efd0865b54043"
  end
  on_intel do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.42/hostvitals-0.1.42-macos-x86_64.tar.gz"
    sha256 "390faeea02c74ff9bd35ae28e178831d2fc706a8583e8c06b43d000306d9ecd2"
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

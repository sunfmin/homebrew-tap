class Hostvitals < Formula
  # audience: agent
  desc "Reads a Mac's CPU, memory, disk and process health without changing anything"
  homepage "https://github.com/sunfmin/hostvitals"
  version "0.1.8"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.8/hostvitals-0.1.8-macos-arm64.tar.gz"
    sha256 "d97a41f20fe51373322a61512a92b5cbda77079c305d5ebc6d527c23a180cb49"
  end
  on_intel do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.8/hostvitals-0.1.8-macos-x86_64.tar.gz"
    sha256 "49435fb689a0a84e2dfc253b165051a6366d3ce850e24f6ae39a2f49c5719d87"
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

class TideCli < Formula
  # audience: agent
  # agent-when: Use when building or changing a command-line tool: every new one, and any repo with a tide-cli.toml (MoonBit).
  desc "Rules and generator for MoonBit CLIs whose help is the manual agents read first"
  homepage "https://github.com/sunfmin/tide-cli"
  version "0.1.90"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-cli-v0.1.90/tide-cli-0.1.90-macos-arm64.tar.gz"
    sha256 "b2341cedeb8301947ca51e9a3d3e1b6e4ae1ce130e14d5048d3edb0935fbbb13"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.90/tide-cli-0.1.90-linux-arm64.tar.gz"
      sha256 "06a4260448894ee63105212acaf0531a1d2d6730857a83d33ef81c4d119b1457"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.90/tide-cli-0.1.90-linux-x86_64.tar.gz"
      sha256 "2340c4938d6c80c0b8ce1a1c3db19b4912de2759eef8072a749821cc6b5c24a9"
    end
  end

  def install
    bin.install "tide-cli"
  end

  test do
    assert_equal "tide-cli #{version}", shell_output("#{bin}/tide-cli --version").strip
  end
end

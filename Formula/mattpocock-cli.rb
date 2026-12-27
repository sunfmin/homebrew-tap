class MattpocockCli < Formula
  # audience: agent
  # agent-when: Use when asked to grill a plan, turn it into a spec or tickets, do TDD, diagnose a bug, or when Matt Pocock is named.
  desc "Runs Matt Pocock's skills as steps: design-tree grilling, tickets, reviews"
  homepage "https://github.com/sunfmin/mattpocock-cli"
  version "0.1.14"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/mattpocock-cli-v0.1.14/mattpocock-cli-0.1.14-macos-arm64.tar.gz"
    sha256 "fe628b490c7b1ed567aaa81cae82a9aa389f3e26d151c2fa10062940f073027c"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/mattpocock-cli/releases/download/v0.1.14/mattpocock-cli-0.1.14-linux-arm64.tar.gz"
      sha256 "b8d1e08f59251d389d9d1a853492d5e05bcbaf2fad90d3538b08eb8686c69715"
    end
    on_intel do
      url "https://github.com/sunfmin/mattpocock-cli/releases/download/v0.1.14/mattpocock-cli-0.1.14-linux-x86_64.tar.gz"
      sha256 "279d4818e07f62de7d0a7b4a50868650a5cc494a72e0ed1f91d88ed8fe695872"
    end
  end

  def install
    bin.install "mattpocock-cli"
  end

  test do
    assert_equal "mattpocock-cli #{version}", shell_output("#{bin}/mattpocock-cli --version").strip
  end
end

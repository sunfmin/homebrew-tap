class MattpocockCli < Formula
  # audience: agent
  # agent-when: Use when asked to grill a plan, turn it into a spec or tickets, do TDD, diagnose a bug, or when Matt Pocock is named.
  desc "Runs Matt Pocock's skills as steps: design-tree grilling, tickets, reviews"
  homepage "https://github.com/sunfmin/mattpocock-cli"
  version "0.1.15"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/mattpocock-cli-v0.1.15/mattpocock-cli-0.1.15-macos-arm64.tar.gz"
    sha256 "11fe65a9aa4d638326e4bcc19513695835c6f3a8d97f88829b1ecfd341658534"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/mattpocock-cli/releases/download/v0.1.15/mattpocock-cli-0.1.15-linux-arm64.tar.gz"
      sha256 "2a92101763cdc2f5b5b1b4ba5c14235e2bff8dd4a7ed00e530702a4e14e4ec14"
    end
    on_intel do
      url "https://github.com/sunfmin/mattpocock-cli/releases/download/v0.1.15/mattpocock-cli-0.1.15-linux-x86_64.tar.gz"
      sha256 "800f677aeb94d2c26197ab6eda7112f1a9f3d3aaccc2fff29db1b32eceb71f33"
    end
  end

  def install
    bin.install "mattpocock-cli"
  end

  test do
    assert_equal "mattpocock-cli #{version}", shell_output("#{bin}/mattpocock-cli --version").strip
  end
end

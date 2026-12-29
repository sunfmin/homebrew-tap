class MattpocockCli < Formula
  # audience: agent
  # agent-when: Use when asked to grill a plan, turn it into a spec or tickets, do TDD, diagnose a bug, or when Matt Pocock is named.
  desc "Runs Matt Pocock's skills as steps: design-tree grilling, tickets, reviews"
  homepage "https://github.com/sunfmin/mattpocock-cli"
  version "0.1.16"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/sunfmin/homebrew-tap/releases/download/mattpocock-cli-v0.1.16/mattpocock-cli-0.1.16-macos-arm64.tar.gz"
    sha256 "1892bbfd3064ef3023b02cbc49fabe5c9edc93c377144e23d20d460b6c6132a4"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/mattpocock-cli/releases/download/v0.1.16/mattpocock-cli-0.1.16-linux-arm64.tar.gz"
      sha256 "11810d98ac56b36f7b645fa9bb2ef2d78e07a26271a533c1950022333e4d03af"
    end
    on_intel do
      url "https://github.com/sunfmin/mattpocock-cli/releases/download/v0.1.16/mattpocock-cli-0.1.16-linux-x86_64.tar.gz"
      sha256 "0079c5f8602538b5b55860d230e1efc671dc8a70d4f65251744a47bc4946f94f"
    end
  end

  def install
    bin.install "mattpocock-cli"
  end

  test do
    assert_equal "mattpocock-cli #{version}", shell_output("#{bin}/mattpocock-cli --version").strip
  end
end

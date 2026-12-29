class TideCli < Formula
  # audience: agent
  # agent-when: Use when building or changing a command-line tool: every new one, and any repo with a tide-cli.toml (MoonBit).
  desc "Rules and generator for MoonBit CLIs whose help is the manual agents read first"
  homepage "https://github.com/sunfmin/tide-cli"
  version "0.1.91"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-cli-v0.1.91/tide-cli-0.1.91-macos-arm64.tar.gz"
    sha256 "97be8469822058a830bea351a432503faae8febc08854e8788fa19f641198eae"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.91/tide-cli-0.1.91-linux-arm64.tar.gz"
      sha256 "9cc2d0e911963f3236d5f86c53828d02d5e26d0356234ed5aea4327523e5a993"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.91/tide-cli-0.1.91-linux-x86_64.tar.gz"
      sha256 "2d35e0e2ceccd0dab489f0a9608b5ea46e6149d41865239c22c27415f65a1625"
    end
  end

  def install
    bin.install "tide-cli"
  end

  test do
    assert_equal "tide-cli #{version}", shell_output("#{bin}/tide-cli --version").strip
  end
end

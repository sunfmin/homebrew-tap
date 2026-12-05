class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.10"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.10/hoist-0.1.10-macos-universal.tar.gz"
    sha256 "654b32247369a8b3ee4488368d19994f35b60833daf31dc478ef740ae1336127"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.10/hoist-0.1.10-linux-arm64.tar.gz"
      sha256 "904e49f7807f2355a11387165fd70830046e8c55a278e87b0fe3d761174638fa"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.10/hoist-0.1.10-linux-x86_64.tar.gz"
      sha256 "59d6130e927d5e192d3b239fb42c1a7735eef889a7716378e333d0f473e46fb9"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end

class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.38"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.38/hoist-0.1.38-macos-universal.tar.gz"
    sha256 "3a1a21d49996f9256ad41aa8dfde97879e62e3fecd504457a9dfb67ad3017780"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.38/hoist-0.1.38-linux-arm64.tar.gz"
      sha256 "c4f1aff1cfdcb50bc3f3bf0e2fceb8b9881ab07f908d86cd41987d4104632b93"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.38/hoist-0.1.38-linux-x86_64.tar.gz"
      sha256 "33bb1b07aa696f5d659f6ed99cd66305859f5e74a7198a79460ff9986c0c1614"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end

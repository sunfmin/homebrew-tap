class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.60"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.60/hoist-0.1.60-macos-universal.tar.gz"
    sha256 "ed3815b6b18f280c8ea49e3d0c36777fbba4679313976e0c6360dc9907e9a8e0"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.60/hoist-0.1.60-linux-arm64.tar.gz"
      sha256 "c934628e5e256aaaf483cbb8e338fd9e0999b928713e376fc2fae250f10f3177"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.60/hoist-0.1.60-linux-x86_64.tar.gz"
      sha256 "1f0699375f08676293540bf505889788d327ea95e9733a4d7be405f34c30ac46"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end

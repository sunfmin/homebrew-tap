class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.7"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.7/hoist-0.1.7-macos-universal.tar.gz"
    sha256 "57f09dbc04f7b11fc256e452e67f0c9b755767e47cbe9a0cb55b79be873a7355"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.7/hoist-0.1.7-linux-arm64.tar.gz"
      sha256 "d1b5303b099bfdc9557e0a2255e9bde698d762dc7c4853cece9a356531c46dc3"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.7/hoist-0.1.7-linux-x86_64.tar.gz"
      sha256 "8d6214caa3fb7498412792eb14b96bba1751f9e43bab72bec7dd2f703016a772"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end

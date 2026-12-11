class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.76"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.76/frictionfit-0.1.76-macos-universal.tar.gz"
    sha256 "dcb4688b834dd2e32eec50f90e4a707d431eed3aa1bcfd8931b9a74e728fb1e8"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.76/frictionfit-0.1.76-linux-arm64.tar.gz"
      sha256 "14b287c490bc7b3f821c9da44c496b7e7b2655953c2d90e31be5a9856b33ef68"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.76/frictionfit-0.1.76-linux-x86_64.tar.gz"
      sha256 "2b0503c10ef74566dd009155e2be503fc1c74b546eefaaa2e4c482006e284244"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end

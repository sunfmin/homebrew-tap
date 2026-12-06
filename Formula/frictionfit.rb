class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.16"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.16/frictionfit-0.1.16-macos-universal.tar.gz"
    sha256 "69bb987e07ba53af07fceb1116c26dd8996534c66e4a449d3e08e3669525f808"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.16/frictionfit-0.1.16-linux-arm64.tar.gz"
      sha256 "9e86b971db30151c3302b96163274068f8435ef9d31f4581ba40a88356b83583"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.16/frictionfit-0.1.16-linux-x86_64.tar.gz"
      sha256 "a213f531cdb22cc71f3cd9b01097bf2e410a7e0a61f0d7474d510e5dace0e72b"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end

class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.46"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.46/graduate-0.1.46-macos-universal.tar.gz"
    sha256 "4758394d15bea27775e3d1899cf6c0aa86b22c1f8fe083a5256116bf67ca42ff"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.46/graduate-0.1.46-linux-arm64.tar.gz"
      sha256 "24a1acd25856084e31434e0273a9e0564a03e69d82dd64e5d49ba73e1e447419"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.46/graduate-0.1.46-linux-x86_64.tar.gz"
      sha256 "f9e44af8adc03b8e40c41ef6329caf75c334abe7345d0b6dc88896da9fa8785a"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end

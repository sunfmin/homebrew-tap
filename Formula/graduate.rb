class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.42"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.42/graduate-0.1.42-macos-universal.tar.gz"
    sha256 "3f3a62cb1e018fb45f15281d538afa36953ceb394d24cfb4161433c25a3409da"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.42/graduate-0.1.42-linux-arm64.tar.gz"
      sha256 "098cd65753c461e031e0d94163d33d6ec85b9f683a06e33c9589fe91b876ea22"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.42/graduate-0.1.42-linux-x86_64.tar.gz"
      sha256 "63bbee97059f6be74546d963adfd4287ba71c7bd9ea8451ef143186e7b215adf"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end

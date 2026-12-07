class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.55"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.55/graduate-0.1.55-macos-universal.tar.gz"
    sha256 "030f5a7d8d601c0d0b042aca86cf82a5ffd9174b1c839698cbdb5491753476c7"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.55/graduate-0.1.55-linux-arm64.tar.gz"
      sha256 "d3052e379e13295702c65f09168c748d4d055b6d1e748910aabd16d7e35afe65"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.55/graduate-0.1.55-linux-x86_64.tar.gz"
      sha256 "4e867be3d62d8827a8f151825ab68f12e02d64237c9042e2e322a289ae48f9e0"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end

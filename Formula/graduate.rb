class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.50"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.50/graduate-0.1.50-macos-universal.tar.gz"
    sha256 "de8dc261904ea8aa17d8044a985d7f3c6ee73861e2aa7a6ca4f876e0dcbb68ee"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.50/graduate-0.1.50-linux-arm64.tar.gz"
      sha256 "c280a1382a12b24aa387f7bbd0808774eb295070fbba1be25e8e472728aea93a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.50/graduate-0.1.50-linux-x86_64.tar.gz"
      sha256 "2086bc0b4f944ae46e1d4fdac072e00165427ed5362bb759629f450880c8d1d8"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end

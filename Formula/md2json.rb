class Md2json < Formula
  desc "Converts Markdown (CommonMark + GFM) to an mdast-style JSON tree"
  homepage "https://github.com/sunfmin/md2json"
  version "0.2.6"

  on_macos do
    on_intel do
      url "https://github.com/sunfmin/md2json/releases/download/v0.2.6/md2json-darwin-amd64"
      sha256 "9a2e05fd60a43d9e0d5866641690bbe802fa28ef9faf8493a9621873146a94cc"
    end
    on_arm do
      url "https://github.com/sunfmin/md2json/releases/download/v0.2.6/md2json-darwin-arm64"
      sha256 "70acf56bc56f83151bf598127c3654500316441ca4ac2ce031f0015fba9a7290"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sunfmin/md2json/releases/download/v0.2.6/md2json-linux-amd64"
      sha256 "f133684714fdfe898c527252e78d10c26ce4acbb1d1005e578d57aa1d620e90d"
    end
    on_arm do
      url "https://github.com/sunfmin/md2json/releases/download/v0.2.6/md2json-linux-arm64"
      sha256 "736cd0e3c2f2f463ddf981803bb9a501bb29ecd981c43764de81e5b114c9782c"
    end
  end

  def install
    binary = Dir["md2json-*"].first
    bin.install binary => "md2json"
  end

  test do
    assert_match "md2json #{version}", shell_output("#{bin}/md2json -V")
  end
end

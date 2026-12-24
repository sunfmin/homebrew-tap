class Md2json < Formula
  desc "Converts Markdown (CommonMark + GFM) to an mdast-style JSON tree"
  homepage "https://github.com/sunfmin/md2json"
  version "0.2.7"

  on_macos do
    on_intel do
      url "https://github.com/sunfmin/md2json/releases/download/v0.2.7/md2json-darwin-amd64"
      sha256 "61e59ba8c4e0031439b1501eeddc3f1316f1a303aa2100b0cc7839aa18f2c910"
    end
    on_arm do
      url "https://github.com/sunfmin/md2json/releases/download/v0.2.7/md2json-darwin-arm64"
      sha256 "c9f2c47436f4422b9edae0f1c29196c91ac65bb987aa1da61bf07fdd7b7c8122"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sunfmin/md2json/releases/download/v0.2.7/md2json-linux-amd64"
      sha256 "163100f5066e3a94a48b0f004e46b418b51ba4c9cedef1a9d1fd7a9992a7bf02"
    end
    on_arm do
      url "https://github.com/sunfmin/md2json/releases/download/v0.2.7/md2json-linux-arm64"
      sha256 "c70dd9d90cdafe0a66064624828b5d13ac8b40063d7eac7cd20b3a3b8b3e80c1"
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

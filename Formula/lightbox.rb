class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.69"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.69/lightbox-0.1.69-macos-universal.tar.gz"
    sha256 "eae78ee5b589f1ff05254bb159be39a2636a0f4079064b91df307726de2cd966"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.69/lightbox-0.1.69-linux-arm64.tar.gz"
      sha256 "4e7ad33d770e8582f24cd1525b044057077bcf5990dfaa74e1a5de8f4719dfeb"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.69/lightbox-0.1.69-linux-x86_64.tar.gz"
      sha256 "e630f1b0591fc1ffa358eccca59c052123aa2e9bc0872ae659a4548573f90da5"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end

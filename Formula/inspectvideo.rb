class Inspectvideo < Formula
  # audience: agent
  desc "Turns an online video into speech and on-screen text a model can answer from"
  homepage "https://github.com/sunfmin/inspectvideo"
  version "0.2.13"

  depends_on "ffmpeg"
  depends_on "llama.cpp"
  depends_on "whisper-cpp"
  depends_on "yt-dlp"

  on_macos do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.13/inspectvideo-0.2.13-macos-arm64.tar.gz"
      sha256 "de6e9af042b5ce1a8abcb2d1808ba34c2bc2ed2eea8418cb63d39b70da789cf3"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.13/inspectvideo-0.2.13-macos-x86_64.tar.gz"
      sha256 "a29928196f8452fad884ee0d5ab337424738d3707cfeb39ffee41917072d2845"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.13/inspectvideo-0.2.13-linux-arm64.tar.gz"
      sha256 "1890a51c1bca1acf405c05003db92b6aaf6df971050c8c76076dcaa3a7473cc0"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.13/inspectvideo-0.2.13-linux-x86_64.tar.gz"
      sha256 "6a98ad5c412a7ab6ab50f92a9b26f9832582e04858acb721baa9fce3191797ea"
    end
  end

  def install
    bin.install "inspectvideo"
  end

  def caveats
    <<~EOS
      inspectvideo downloads no model weights: each must be in the Hugging
      Face cache before a Video is processed, fetched once (~11GB) with
      `hf download`. Get the Hugging Face CLI, then run
        brew install hf
        inspectvideo doctor
      doctor names the exact `hf download <repo> <file>` line of every
      model that is missing.
    EOS
  end

  test do
    assert_equal "inspectvideo #{version}", shell_output("#{bin}/inspectvideo --version").strip
  end
end

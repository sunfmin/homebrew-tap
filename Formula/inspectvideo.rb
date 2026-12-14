class Inspectvideo < Formula
  # audience: agent
  desc "Turns an online video into speech and on-screen text a model can answer from"
  homepage "https://github.com/sunfmin/inspectvideo"
  version "0.2.8"

  depends_on "ffmpeg"
  depends_on "llama.cpp"
  depends_on "whisper-cpp"
  depends_on "yt-dlp"

  on_macos do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.8/inspectvideo-0.2.8-macos-arm64.tar.gz"
      sha256 "fdff1e1e19d7ab455543d76cfedea807cfb56fa7c54cc02e4d5909543708ac20"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.8/inspectvideo-0.2.8-macos-x86_64.tar.gz"
      sha256 "52cd3348a934ffd6ece94fff753490d2dd2ef6db7cfea045b01e912ab1bbfa19"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.8/inspectvideo-0.2.8-linux-arm64.tar.gz"
      sha256 "3a514362f9bf606a1ceb1c81e42bab6c2ef07f521f64153d8e94cf81416f215c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.8/inspectvideo-0.2.8-linux-x86_64.tar.gz"
      sha256 "284739a4a805f548963e63060286e9eba983ec08d10e293dd903e9feac78565d"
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

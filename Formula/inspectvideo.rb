class Inspectvideo < Formula
  # audience: agent
  desc "Turns an online video into speech and on-screen text a model can answer from"
  homepage "https://github.com/sunfmin/inspectvideo"
  version "0.2.7"

  depends_on "ffmpeg"
  depends_on "llama.cpp"
  depends_on "whisper-cpp"
  depends_on "yt-dlp"

  on_macos do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.7/inspectvideo-0.2.7-macos-arm64.tar.gz"
      sha256 "6da9e507532383df039376034a5bda2d23f72a1bc0dbf7c8580e8950d9660f1a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.7/inspectvideo-0.2.7-macos-x86_64.tar.gz"
      sha256 "555d6955867380efff9b7865c5d0c554873ff609407aa23056e91dae8a208911"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.7/inspectvideo-0.2.7-linux-arm64.tar.gz"
      sha256 "650e4bfa7264a91fb22557aafcf85ab5df7ed077ab44144beb47052c42952471"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.7/inspectvideo-0.2.7-linux-x86_64.tar.gz"
      sha256 "add8824b1f2de904691540055b26d0937dd7c4ff2eb4f8cd32a8d3422a81c3b2"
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

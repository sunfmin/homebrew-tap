class Inspectvideo < Formula
  # audience: agent
  desc "Turns an online video into speech and on-screen text a model can answer from"
  homepage "https://github.com/sunfmin/inspectvideo"
  version "0.2.15"

  depends_on "ffmpeg"
  depends_on "llama.cpp"
  depends_on "whisper-cpp"
  depends_on "yt-dlp"

  on_macos do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.15/inspectvideo-0.2.15-macos-arm64.tar.gz"
      sha256 "d4ccb139bde8feb52b48aee05000e744390e2ccc917facdd20c694584169cd72"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.15/inspectvideo-0.2.15-macos-x86_64.tar.gz"
      sha256 "8a537ede2ba438ca0d29c4ea3088cd7212bc39f045641648693e1e6680f8d47a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.15/inspectvideo-0.2.15-linux-arm64.tar.gz"
      sha256 "a0f96da88745a848a99bb624c6f2ca2c92309c5c4fe3bbce12726af9f2417b6d"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.15/inspectvideo-0.2.15-linux-x86_64.tar.gz"
      sha256 "0942dba68c33a15f0d12bc778e35282df8512446d48d3a3ce554c339d438dfd0"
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

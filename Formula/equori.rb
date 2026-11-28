# Rendered by scripts/render-formula.sh on each release (ADR 022, R5); edit the template, not the tap.
class Equori < Formula
  desc "Self-hosted personal finance manager"
  homepage "https://github.com/andrelopes-code/equori"
  version "0.1.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/andrelopes-code/equori/releases/download/v0.1.6/equori_0.1.6_darwin_arm64.tar.gz"
      sha256 "d0d1abc8c20211840f0e04765c080b0187017d6b0baf316ec7f7909dc1373763"
    end
    on_intel do
      url "https://github.com/andrelopes-code/equori/releases/download/v0.1.6/equori_0.1.6_darwin_amd64.tar.gz"
      sha256 "50904794370278ded19c5ec7612fc42e57b605bf2622468dac5870937b5e7946"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/andrelopes-code/equori/releases/download/v0.1.6/equori_0.1.6_linux_arm64.tar.gz"
      sha256 "9a8e8e4eb865f543a1654819a59a71c88eb1eec30a3d8a8e2d333020d33d17fc"
    end
    on_intel do
      url "https://github.com/andrelopes-code/equori/releases/download/v0.1.6/equori_0.1.6_linux_amd64.tar.gz"
      sha256 "6b34537c8f00c01c2fca0d85a896e38e286b27630f6a8b2b5212b66367300b8b"
    end
  end

  depends_on "postgresql@18"

  def install
    libexec.install "equori"
    (bin/"equori").write_env_script libexec/"equori", EQUORI_POSTGRES_BIN: Formula["postgresql@18"].opt_bin
  end

  service do
    run [opt_bin/"equori", "serve"]
    environment_variables EQUORI_HTTP_ADDR: "127.0.0.1:8080"
    keep_alive true
    log_path var/"log/equori.log"
    error_log_path var/"log/equori.log"
  end

  def caveats
    <<~EOS
      Start equori in the background:
        brew services start equori
      Create the first user:
        equori user create --email you@example.com --language <code> --region <country> --admin
      Then open http://127.0.0.1:8080

      Data, backups, secret.key and settings (equori.env) live in
        ~/Library/Application Support/equori   on macOS
        ~/.local/share/equori                  on Linux
      Back up secret.key apart from the backups: equori secrets key prints it.
    EOS
  end

  test do
    assert_match "postgresql >= 18", shell_output("#{bin}/equori version")
  end
end

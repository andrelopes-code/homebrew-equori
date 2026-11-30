# Rendered by scripts/render-formula.sh on each release (ADR 022, R5); edit the template, not the tap.
class Equori < Formula
  desc "Self-hosted personal finance manager"
  homepage "https://github.com/andrelopes-code/equori"
  version "0.1.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/andrelopes-code/equori/releases/download/v0.1.7/equori_0.1.7_darwin_arm64.tar.gz"
      sha256 "05e1a24c3c9cf5da046affae397a15e4a8182fa13f621bdd7727a23166f294fb"
    end
    on_intel do
      url "https://github.com/andrelopes-code/equori/releases/download/v0.1.7/equori_0.1.7_darwin_amd64.tar.gz"
      sha256 "d19b46ae7a233b8846c9b99b49edc64e61c7546b1773c6b3dc5f836c032fbe06"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/andrelopes-code/equori/releases/download/v0.1.7/equori_0.1.7_linux_arm64.tar.gz"
      sha256 "abf22ca266090eeea3997ceeae7ea84f213e346297cc2518120e07e26bcd5bdb"
    end
    on_intel do
      url "https://github.com/andrelopes-code/equori/releases/download/v0.1.7/equori_0.1.7_linux_amd64.tar.gz"
      sha256 "37fca75f654330a689320b2f6b13eae2143c50e7714c694dfb6ab6c40608944a"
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

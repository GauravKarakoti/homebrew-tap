class Secureflow < Formula
  desc "AI-powered DevSecOps security CLI for scanning codebases, secrets, and diffs"
  homepage "https://github.com/GauravKarakoti/SecureFlow"
  version "3.33.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/GauravKarakoti/SecureFlow/releases/download/cli-v3.33.0/secureflow-3.33.0-darwin-arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    else
      url "https://github.com/GauravKarakoti/SecureFlow/releases/download/cli-v3.33.0/secureflow-3.33.0-darwin-x64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/GauravKarakoti/SecureFlow/releases/download/cli-v3.33.0/secureflow-3.33.0-linux-arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    else
      url "https://github.com/GauravKarakoti/SecureFlow/releases/download/cli-v3.33.0/secureflow-3.33.0-linux-x64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  def install
    bin.install "secureflow"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/secureflow --version").strip
  end
end

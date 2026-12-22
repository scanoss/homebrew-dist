class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.16.3/earnie_0.16.3_darwin_arm64.tar.gz"
      sha256 "4ba2844170fb02d26091dd83c5ccd2db2344f3c24846d1cebcc8f1a9b03fbc6b"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.16.3/earnie_0.16.3_darwin_amd64.tar.gz"
      sha256 "f8de3289ebc3700f9237cc07a0734b243b683d3c6fbf0d74fc0a1d696691ab4a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.16.3/earnie_0.16.3_linux_arm64.tar.gz"
      sha256 "03e8845c79b9d0766e0b4f299942bc44f90d0ed99b12092ba115d400facf8126"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.16.3/earnie_0.16.3_linux_amd64.tar.gz"
      sha256 "014dd54cd7ac58093fe284596d0454380d22cfb4455be552349625398d2d598f"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end

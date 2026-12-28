class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.26.0/earnie_0.26.0_darwin_arm64.tar.gz"
      sha256 "4a73751e467898ecc111aa1524d0c443bcfc27f4ebd05201dab18e137c49e21a"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.26.0/earnie_0.26.0_darwin_amd64.tar.gz"
      sha256 "5a73ed0f8bb6f9f779a0055743a85c7fda4bca464050dd51df63a0744c6f1cab"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.26.0/earnie_0.26.0_linux_arm64.tar.gz"
      sha256 "58524f7f6fe7f9da309e6f4ca98b412fb6c75bcc52e8d68bc0f385d1688401f0"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.26.0/earnie_0.26.0_linux_amd64.tar.gz"
      sha256 "022a704120e4cfce34fa2e13b21c9b0bda1817b1d4901fd3d5df2c0b07c2672e"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end

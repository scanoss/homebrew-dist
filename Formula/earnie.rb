class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.18.0/earnie_0.18.0_darwin_arm64.tar.gz"
      sha256 "9810a39c7304608dc6f4794da76ba940ec3ed0dc048d8e5854a5e985d1d8c46c"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.18.0/earnie_0.18.0_darwin_amd64.tar.gz"
      sha256 "9c62a6f0175a06872a6c8583aa33eb109cb7f6e5231273f08f407bb7934392b0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.18.0/earnie_0.18.0_linux_arm64.tar.gz"
      sha256 "be7ecc1533daceb39527b2fee6f7dd2249b539a6f96b5255f9d36ba547b2296e"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.18.0/earnie_0.18.0_linux_amd64.tar.gz"
      sha256 "59849575fc8e33aa8e24620a481bad6e2a637dc02a7d7d7cf9865dc8870a6499"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end

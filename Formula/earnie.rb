class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.2/earnie_0.19.2_darwin_arm64.tar.gz"
      sha256 "bbbff639324d4a0876e1eb310a781de9be18f5bcb158723ca4ce620adf783849"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.2/earnie_0.19.2_darwin_amd64.tar.gz"
      sha256 "2d8a4b629cdaccb80600fee8b8a3524066518e9e193d9ba00076d0a56c7f4045"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.2/earnie_0.19.2_linux_arm64.tar.gz"
      sha256 "b8ae78bb65cf1511b7681755defd16cf730aa41b218b4bbe602eb9a7039c2611"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.2/earnie_0.19.2_linux_amd64.tar.gz"
      sha256 "255b322b6b3323b371ca8694a20e54c5d1eb7a5caa9a46d641745500a7ec8048"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end

class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.16.2/earnie_0.16.2_darwin_arm64.tar.gz"
      sha256 "9c10453d81a805735e4ce552428f7a5ec8dca58fa3395fa00882e1fd349bea12"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.16.2/earnie_0.16.2_darwin_amd64.tar.gz"
      sha256 "dddd0d7e9ca79fb1d0893ae4cf633ed1647274bd732c5eb11bec365d9299d0df"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.16.2/earnie_0.16.2_linux_arm64.tar.gz"
      sha256 "722b9938ae36c879ce02dcd920b0e684287c43807f8ac7362ca077b3f1b1f535"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.16.2/earnie_0.16.2_linux_amd64.tar.gz"
      sha256 "c92accff0f029f07d4509edc565520c5d20129a75979423b1a2c5e051ac00623"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end

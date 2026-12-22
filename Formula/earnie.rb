class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.16.4/earnie_0.16.4_darwin_arm64.tar.gz"
      sha256 "1285278e52aefbe4eedd38d8994ac8066baa933fe17ec5ef06a24e83bfee8899"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.16.4/earnie_0.16.4_darwin_amd64.tar.gz"
      sha256 "f7ab100a62e6470ca36b446d5b02366194ec122adb0d259b8d79878b44164cb3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.16.4/earnie_0.16.4_linux_arm64.tar.gz"
      sha256 "9fff80bb506cf2d1a81b0ce9556aaf880133b4b88cb97fcaf9282c7ea04c7953"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.16.4/earnie_0.16.4_linux_amd64.tar.gz"
      sha256 "b3be87d4abc2ef38e4ecf6735bc2c35a2cb4966655dda1e6888c248710c75fe6"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end

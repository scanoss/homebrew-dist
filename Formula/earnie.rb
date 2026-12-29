class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.28.0/earnie_0.28.0_darwin_arm64.tar.gz"
      sha256 "f568472f189b21b24dfc8bfdef6c90725e65d7922d6705d9625fd5f5f8fdb316"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.28.0/earnie_0.28.0_darwin_amd64.tar.gz"
      sha256 "9eeb7f3ed28b96b7fbf8eff0b61c0946332972ab03c413f0075f348354491ef0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.28.0/earnie_0.28.0_linux_arm64.tar.gz"
      sha256 "02941267a2807bd3957b38dfc68107a6f6e7db913669b34af0e9c263b6c7ee88"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.28.0/earnie_0.28.0_linux_amd64.tar.gz"
      sha256 "e85a2283734cc2dfb58f9e649a5f2f9170089e8101c3fc101d31b2aab182ca3c"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end

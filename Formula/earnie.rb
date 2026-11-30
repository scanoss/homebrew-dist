class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.12.0/earnie_0.12.0_darwin_arm64.tar.gz"
      sha256 "723397f9833ed388a39db32e8b44762a1ad3135dbd4fba9dc4e4e4e895776317"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.12.0/earnie_0.12.0_darwin_amd64.tar.gz"
      sha256 "1c17a3cb6b0aee1c2a1510196ef8838ac52f19680192db4c9917671f365f893e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.12.0/earnie_0.12.0_linux_arm64.tar.gz"
      sha256 "9a60bfbf2692b92db541d6d39749e9322d8e35ff02497049dc0edacf8bc37604"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.12.0/earnie_0.12.0_linux_amd64.tar.gz"
      sha256 "b6d36914e7556ad3e410d0cf30ba7a4778db359d79125ee312d64506e0f544aa"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end

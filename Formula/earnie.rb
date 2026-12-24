class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.3/earnie_0.19.3_darwin_arm64.tar.gz"
      sha256 "7dc455d7480eaa269685fc041758471837ead885224f7a00f5cb4c567c9c826e"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.3/earnie_0.19.3_darwin_amd64.tar.gz"
      sha256 "15bf1ea388e50b21ee0fb37ee2d5e2932f6f3c8081b5fc8a78c004770fe022d6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.3/earnie_0.19.3_linux_arm64.tar.gz"
      sha256 "b66ef68ca9d839a1a66201ea9053df5513df13cbe7bde65144186bf41bf1f7ee"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.3/earnie_0.19.3_linux_amd64.tar.gz"
      sha256 "1d9f2c189dfcda5fe0cf77c503b5352f5377fd09f65bccfa7bcb698f19d533fe"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end

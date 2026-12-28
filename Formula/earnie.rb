class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.10/earnie_0.19.10_darwin_arm64.tar.gz"
      sha256 "7fb5b6cd6df8a64d4053eb66d5885cc558c9642b5ec362cc0ae08ef869dc6d32"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.10/earnie_0.19.10_darwin_amd64.tar.gz"
      sha256 "e08765b65ab281f9d9d1b859e7e23c036274c23a6a5ca2d1bc03bfc4cb2d6917"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.10/earnie_0.19.10_linux_arm64.tar.gz"
      sha256 "cbf387891cd3ee1cce1cca71d193e0670046ab5c6825e0254b99f81ac9c81039"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.10/earnie_0.19.10_linux_amd64.tar.gz"
      sha256 "e96d9cb3e2753c8d9ac0ec6076c6d0e665b65b144e6cfa97957ad1256ebd0069"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end

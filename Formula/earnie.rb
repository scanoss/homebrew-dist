class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.14.0/earnie_0.14.0_darwin_arm64.tar.gz"
      sha256 "af656beb94eb0fd071a856ea9cd3ff9e0d21efc82a0779e96ef4d232348e56fe"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.14.0/earnie_0.14.0_darwin_amd64.tar.gz"
      sha256 "4c565ab0d5a24d13308200469ca091f7db75123638804c168a8028d6cef3ea88"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.14.0/earnie_0.14.0_linux_arm64.tar.gz"
      sha256 "e86244f7435d4561200014311fdbf3e85a58d9ae247352ecb23e4d177794745c"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.14.0/earnie_0.14.0_linux_amd64.tar.gz"
      sha256 "4ccf69c031fec61cb229890ce2f7d78810e77120e0c94d29c541ab2a16995e34"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end

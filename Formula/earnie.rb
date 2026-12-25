class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.9/earnie_0.19.9_darwin_arm64.tar.gz"
      sha256 "b0c936f066b3ccfa186208035b8570ed2d85a9cf6a5f409f51109fd168d371e5"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.9/earnie_0.19.9_darwin_amd64.tar.gz"
      sha256 "27eafb81d4f530809decf15f036d898776fbff47c85631b865e5278341f2dfe0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.9/earnie_0.19.9_linux_arm64.tar.gz"
      sha256 "ce97f0d04c09a21e76a23b99ab3da6b09ce7fb42ce82dca2e63386d5151e88fb"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.9/earnie_0.19.9_linux_amd64.tar.gz"
      sha256 "9c45fd5302d703915aadf70fda2a6addd59e64a616816fc69ee6ce79b7d839fe"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end

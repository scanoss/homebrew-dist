class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.6/earnie_0.19.6_darwin_arm64.tar.gz"
      sha256 "1fe1b123849a3a84d50e5b2e2fc353e62b4969a034eff9f85866d86a25968995"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.6/earnie_0.19.6_darwin_amd64.tar.gz"
      sha256 "2ce7817d284eddc54258f9d300e7850fd4fd65bfa52ccb25c7ae98c2f4edc3d2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.6/earnie_0.19.6_linux_arm64.tar.gz"
      sha256 "5ec32e058f6a45aa1ea480b0124dd2b47bdcf34b42a11fda1a06887ea4b5f825"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.6/earnie_0.19.6_linux_amd64.tar.gz"
      sha256 "44be508364c75d99fe04a8759e359d88658382daa578ca1b5d88b1a7ba268fb8"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end

class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.13.0/earnie_0.13.0_darwin_arm64.tar.gz"
      sha256 "8c7dd0260e1c2c1f25f11c5aaa28b912917aea4699f62b93ae9adf5f6eaa5b90"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.13.0/earnie_0.13.0_darwin_amd64.tar.gz"
      sha256 "ef9695324c50d7f5719e5e1e6f5f483d0aeb815ed5dba6f8b6c7c46092a45a51"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.13.0/earnie_0.13.0_linux_arm64.tar.gz"
      sha256 "bbc81f16d266950fe50b5bf1f05ee1afd5cbacb675867e9fa27a04e27f2b7060"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.13.0/earnie_0.13.0_linux_amd64.tar.gz"
      sha256 "9901e75092505bf370deb2d4d8899494d673fe5986402130d2cdcd3f63201c7d"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end

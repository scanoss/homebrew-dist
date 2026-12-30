class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.29.1/earnie_0.29.1_darwin_arm64.tar.gz"
      sha256 "3de20999034db3c36a05ef345acc9a739689e5acc773cd41503e6266c0b94872"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.29.1/earnie_0.29.1_darwin_amd64.tar.gz"
      sha256 "563601195b06f44de11a997556353baa27c681b376002566370e9c9f6ae0dc76"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.29.1/earnie_0.29.1_linux_arm64.tar.gz"
      sha256 "b3f1aad48f31338fecdd455de130a83c4edfd8fb6aab304b71920eb5be61394d"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.29.1/earnie_0.29.1_linux_amd64.tar.gz"
      sha256 "12fd079c7e5815f6ee376ade8b50a980a58af53f1cb901bd3e64220258905e28"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end

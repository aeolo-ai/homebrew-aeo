class Aeo < Formula
  desc "GEO CLI for AI search engine visibility"
  homepage "https://github.com/aeolo-ai/aeo"
  version "2.3.52"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aeolo-ai/aeo/releases/download/v2.3.52/aeo_darwin_arm64.tar.gz"
      sha256 "8ecef95cc3ae7b511f27d8e4073640ef1aa6116a71a0dfe8a47b40ebc7b89195"
    else
      url "https://github.com/aeolo-ai/aeo/releases/download/v2.3.52/aeo_darwin_amd64.tar.gz"
      sha256 "e3028ff834d68121c72800b08d40bd9932e9e04ddbf6e0af36c973a592c28414"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aeolo-ai/aeo/releases/download/v2.3.52/aeo_linux_arm64.tar.gz"
      sha256 "9a8522e64a97b05b8f5489b52d0729f76ee4d48a4c0b6c6d282f5407d2295a75"
    else
      url "https://github.com/aeolo-ai/aeo/releases/download/v2.3.52/aeo_linux_amd64.tar.gz"
      sha256 "662b67d7ba081a68014167cd069068b9c7759ffa039398b81c639e8fec4dc449"
    end
  end

  def install
    bin.install "aeo"
  end

  test do
    assert_match "aeo", shell_output("#{bin}/aeo --version")
  end
end

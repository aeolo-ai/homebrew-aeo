class Aeo < Formula
  desc "GEO CLI for AI search engine visibility"
  homepage "https://github.com/aeolo-ai/aeo"
  version "2.4.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aeolo-ai/aeo/releases/download/v2.4.1/aeo_darwin_arm64.tar.gz"
      sha256 "78c826ee8bb403e89a93d081ef7f6b08f147850b10b81e469b660bb2c1287da4"
    else
      url "https://github.com/aeolo-ai/aeo/releases/download/v2.4.1/aeo_darwin_amd64.tar.gz"
      sha256 "528b7c8502176fd8b6fdf640d37bb5e1811bcb382350139184cc7f22dd9f1b0b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aeolo-ai/aeo/releases/download/v2.4.1/aeo_linux_arm64.tar.gz"
      sha256 "c7ab2d188ab86b60a5427d2fb8ecb49ab6806f2d54d211836a488b957c96a984"
    else
      url "https://github.com/aeolo-ai/aeo/releases/download/v2.4.1/aeo_linux_amd64.tar.gz"
      sha256 "5d41fad470308cb0fa8b486de2dbe36c2d9f4dea141588295baf709abd688d3f"
    end
  end

  def install
    bin.install "aeo"
  end

  test do
    assert_match "aeo", shell_output("#{bin}/aeo --version")
  end
end

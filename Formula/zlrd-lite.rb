class ZlrdLite < Formula
  desc "Fast log viewer (reader-only, lightweight build)"
  homepage "https://github.com/alaleks/zlrd"
  version "1.3.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alaleks/zlrd/releases/download/v1.3.9/zlrd-lite-aarch64-macos.tar.gz"
      sha256 "660dc6f01efe58bacb493074586f80c88566141a769a9417b5abf445bee0eed4"
    end
    on_intel do
      url "https://github.com/alaleks/zlrd/releases/download/v1.3.9/zlrd-lite-x86_64-macos.tar.gz"
      sha256 "af2849b18a41f76d35d781073009ef39f01a745c60a6aedc07e394b8faa9eade"
    end
  end

  def install
    bin.install "zlrd-lite"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zlrd-lite --version")
  end
end

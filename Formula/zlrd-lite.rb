class ZlrdLite < Formula
  desc "Fast log viewer (reader-only, lightweight build)"
  homepage "https://github.com/alaleks/zlrd"
  version "1.3.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alaleks/zlrd/releases/download/v1.3.10/zlrd-lite-aarch64-macos.tar.gz"
      sha256 "74fa17311ad53af0da8e3eb2c88b1bdf1da3118a4b14d0076fdc9f494ec671d9"
    end
    on_intel do
      url "https://github.com/alaleks/zlrd/releases/download/v1.3.10/zlrd-lite-x86_64-macos.tar.gz"
      sha256 "ba3414ee005f90ab1af402bae4523f83413dc0f242783437584fd98bb45834ad"
    end
  end

  def install
    bin.install "zlrd-lite"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zlrd-lite --version")
  end
end

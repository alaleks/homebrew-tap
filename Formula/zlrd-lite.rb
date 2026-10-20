class ZlrdLite < Formula
  desc "Fast log viewer (reader-only, lightweight build)"
  homepage "https://github.com/alaleks/zlrd"
  version "1.3.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alaleks/zlrd/releases/download/v1.3.5/zlrd-lite-aarch64-macos.tar.gz"
      sha256 "5dda8fd55cd28f2ba4b4ec2801fbf13ca121c56baa1e7f21897e2307f28dcb41"
    end
    on_intel do
      url "https://github.com/alaleks/zlrd/releases/download/v1.3.5/zlrd-lite-x86_64-macos.tar.gz"
      sha256 "a9bf04b049696a7695b60dad260bd9c402506944c124548a9bd9a896f0e29e11"
    end
  end

  def install
    bin.install "zlrd-lite"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zlrd-lite --version")
  end
end

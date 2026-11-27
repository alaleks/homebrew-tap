class ZlrdLite < Formula
  desc "Fast log viewer (reader-only, lightweight build)"
  homepage "https://github.com/alaleks/zlrd"
  version "1.3.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alaleks/zlrd/releases/download/v1.3.7/zlrd-lite-aarch64-macos.tar.gz"
      sha256 "90be9df7c483e7bf8959d6c35008411594cee0291df4533393542f4c90187d1d"
    end
    on_intel do
      url "https://github.com/alaleks/zlrd/releases/download/v1.3.7/zlrd-lite-x86_64-macos.tar.gz"
      sha256 "b49c7761b513f726e4f7d219de42730587e135db428331ae6f5769ff8b48b883"
    end
  end

  def install
    bin.install "zlrd-lite"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zlrd-lite --version")
  end
end

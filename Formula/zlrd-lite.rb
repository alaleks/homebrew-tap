class ZlrdLite < Formula
  desc "Fast log viewer (reader-only, lightweight build)"
  homepage "https://github.com/alaleks/zlrd"
  version "1.3.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alaleks/zlrd/releases/download/v1.3.8/zlrd-lite-aarch64-macos.tar.gz"
      sha256 "be932921da676b61d0a6672a51a7db94692607b792c62607143632681ad48e6f"
    end
    on_intel do
      url "https://github.com/alaleks/zlrd/releases/download/v1.3.8/zlrd-lite-x86_64-macos.tar.gz"
      sha256 "a55d20bebd187102a8178be1c6cc6e1d9681f89aea1475dcc2812317a12d0d7e"
    end
  end

  def install
    bin.install "zlrd-lite"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zlrd-lite --version")
  end
end

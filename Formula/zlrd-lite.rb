class ZlrdLite < Formula
  desc "Fast log viewer (reader-only, lightweight build)"
  homepage "https://github.com/alaleks/zlrd"
  version "1.3.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alaleks/zlrd/releases/download/v1.3.6/zlrd-lite-aarch64-macos.tar.gz"
      sha256 "b633b6f7fb2404670ed1ee0921f470534ddcb80ff2a8de8f3a32eb3b7e000d7f"
    end
    on_intel do
      url "https://github.com/alaleks/zlrd/releases/download/v1.3.6/zlrd-lite-x86_64-macos.tar.gz"
      sha256 "3ae8d65915f8ef1eaca494236e708b167baf335726547bc794f2100cd537796a"
    end
  end

  def install
    bin.install "zlrd-lite"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zlrd-lite --version")
  end
end

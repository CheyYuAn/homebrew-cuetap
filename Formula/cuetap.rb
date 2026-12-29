class Cuetap < Formula
  desc "Typo-free typing for live demos, talks and screencasts"
  homepage "https://github.com/CheyYuAn/CueTap"
  url "https://github.com/CheyYuAn/CueTap/releases/download/v0.5.1/cuetap-0.5.1-macos.tar.gz"
  sha256 "3cffc48c8ed48e6af09df31ef09ec21f8c65a33d1593346fbe9902c50d744977"
  license "MIT"

  depends_on :macos

  def install
    bin.install "cuetap"
    pkgshare.install "html-demo.json"
  end

  def caveats
    <<~EOS
      CueTap needs two permissions before it can intercept or emit keystrokes.
      Grant them in System Settings under Privacy & Security, to whatever
      launches cuetap (Terminal, if you start it there):

        Accessibility
        Input Monitoring

      CueTap is signed ad-hoc, and that signature changes with every release,
      so macOS treats each upgrade as a different program. After upgrading,
      grant both permissions again. Run `cuetap doctor` to confirm.

      Requires macOS 26.3 or later.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cuetap version")
  end
end

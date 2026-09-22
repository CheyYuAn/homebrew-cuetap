class Cuetap < Formula
  desc "Typo-free typing for live demos, talks and screencasts"
  homepage "https://github.com/CheyYuAn/CueTap"
  url "https://github.com/CheyYuAn/CueTap/releases/download/v0.5.0/cuetap-0.5.0-macos.tar.gz"
  sha256 "90c798bc06aef1c72b5fc504ebcd5f3820f00e3380eaee714aa722878a09239e"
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

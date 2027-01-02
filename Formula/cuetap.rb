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
      Run `cuetap start`, click the icon in the menu bar and follow the
      numbered steps. CueTap needs two permissions, granted to whatever
      launches it (Terminal, if you start it there):

        Input Monitoring
        Accessibility

      Coming from a version before 0.6.0, grant both once more. From 0.6.0 on
      the signature stays the same and the permissions survive upgrades.

      Requires macOS 26.3 or later.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cuetap version")
  end
end

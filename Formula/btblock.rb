class Btblock < Formula
  desc "Stop chosen Bluetooth devices connecting, without unpairing them"
  homepage "https://github.com/VK1HF/btblock"
  url "https://github.com/VK1HF/btblock/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "0e467631f06df54b1c22ed286ce8116cc5ef48492e7cf695297c404e73f58496"
  license "MIT"

  depends_on "blueutil"
  depends_on :macos

  def install
    libexec.install "btblock", "btblock.5s.py", "install.sh", "uninstall.sh"
    bin.install_symlink libexec/"btblock"
    bin.install_symlink libexec/"install.sh" => "btblock-setup"
    bin.install_symlink libexec/"uninstall.sh" => "btblock-remove"
  end

  def caveats
    <<~EOS
      For the menu-bar icon:
        brew install --cask swiftbar
      Then turn btblock on for every account on this Mac:
        sudo btblock-setup
    EOS
  end

  test do
    assert_match "btblock", shell_output("#{bin}/btblock help")
  end
end

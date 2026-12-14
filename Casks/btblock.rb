cask "btblock" do
  version "1.0.1"
  sha256 "e07da7b05d12f18092dfa89049169c428beb88f9bb84bab89169b71703e93f17"

  url "https://github.com/VK1HF/btblock/archive/refs/tags/v#{version}.tar.gz"
  name "btblock"
  desc "Stop chosen Bluetooth devices connecting, without unpairing them"
  homepage "https://github.com/VK1HF/btblock"

  depends_on formula: "blueutil"
  depends_on cask: "swiftbar"

  binary "btblock-#{version}/btblock"
  binary "btblock-#{version}/btblock-menu"
  binary "btblock-#{version}/install.sh", target: "btblock-setup"
  binary "btblock-#{version}/uninstall.sh", target: "btblock-remove"

  caveats <<~EOS
    Turn btblock on for every account on this Mac:
      sudo btblock-setup
  EOS
end

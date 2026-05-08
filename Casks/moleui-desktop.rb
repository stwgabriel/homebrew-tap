cask "moleui-desktop" do
  version "0.4.1"
  sha256 arm:   "d5ef01d4ea9a8c424e518c641b45ad588f1a278c07198968f44c8bcd96d063a8",
         intel: "24274f1c7892e6ead85c55b785071ed878769c6733c1530db7081959f3834a0d"

  url "https://github.com/stwgabriel/Moleui/releases/download/V1.36.1/Moleui.Desktop-#{version}-#{arch arm: "arm64", intel: "x64"}.zip"
  name "Moleui Desktop"
  desc "Deep clean and optimize your system"
  homepage "https://github.com/stwgabriel/Moleui"

  app "Moleui Desktop.app"

  zap trash: [
    "~/Library/Application Support/moleui-desktop",
    "~/Library/Caches/moleui-desktop",
    "~/Library/Preferences/stwgabriel.moleui.plist",
    "~/Library/Saved Application State/stwgabriel.moleui.savedState",
  ]
end

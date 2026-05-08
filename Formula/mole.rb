class Mole < Formula
  desc "Deep clean and optimize your Mac"
  homepage "https://github.com/stwgabriel/Moleui"
  url "https://github.com/stwgabriel/Moleui/archive/refs/tags/V1.36.1.tar.gz"
  sha256 "66a4ccfe54f90421388e1fde0b005e664c13909658e1109ebe4c0f897bcd6c68"
  license "MIT"
  head "https://github.com/stwgabriel/Moleui.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on "go" => :build
  depends_on :macos

  resource "binaries-arm64" do
    url "https://github.com/stwgabriel/Moleui/releases/download/V1.36.1/binaries-darwin-arm64.tar.gz"
    sha256 "d87482e501dd3bd413e4f85c9f4e03eaddb2e3c606cbf86ab67822abbc7dfef4"
  end

  resource "binaries-amd64" do
    url "https://github.com/stwgabriel/Moleui/releases/download/V1.36.1/binaries-darwin-amd64.tar.gz"
    sha256 "ae20b0554f8b6794e4b1c9fa9c38dac19b9dc272cbd500fb5d68a8a85b9bee4a"
  end

  def install
    inreplace "mole", 'SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"',
                      "SCRIPT_DIR='#{libexec}'"

    libexec.install "bin", "lib"

    arch_resource = Hardware::CPU.arm? ? "binaries-arm64" : "binaries-amd64"
    resource(arch_resource).stage do
      (libexec/"bin").install Dir["*"]
    end

    bin.install "mole"
    bin.install_symlink bin/"mole" => "mo"
    generate_completions_from_executable(bin/"mole", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mole --version")
    output = shell_output("#{bin}/mole clean --dry-run 2>&1")
    assert_match "Dry run complete - no changes made", output
  end
end

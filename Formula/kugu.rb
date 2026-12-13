class Kugu < Formula
  desc "Design 1320x2868 iPhone App Store screenshots from your terminal or MCP agent"
  homepage "https://kugu.ai/developers/cli/"
  url "https://github.com/musakurel/kugu-cli/releases/download/v1.2.1/kuguai-cli-1.2.1.tgz"
  sha256 "cfe6c7a1a563818c5811e12d8698d62a0abff3bafe92713f7dee69b43b22b512"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kugu --version")
    assert_match "291", shell_output("#{bin}/kugu estimate --num-images 3 --json")
  end
end

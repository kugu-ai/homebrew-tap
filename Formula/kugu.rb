class Kugu < Formula
  desc "Design 1320x2868 iPhone App Store screenshots from your terminal or MCP agent"
  homepage "https://kugu.ai/developers/cli/"
  url "https://github.com/kugu-ai/kugu-cli/releases/download/v1.4.0/kuguai-cli-1.4.0.tgz"
  sha256 "e8d843a3b53f7ccf915d45a9ac4093c4a4b1189d5cd5e3b7bd33d9cdb0be67c2"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kugu --version")
    assert_match "582", shell_output("#{bin}/kugu estimate --json")
    assert_match "Custom v1", shell_output("#{bin}/kugu art-direction")
    assert_match "291", shell_output("#{bin}/kugu estimate --num-images 3 --json")
  end
end

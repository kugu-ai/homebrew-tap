class Kugu < Formula
  desc "Design 1320x2868 iPhone App Store screenshots from your terminal or MCP agent"
  homepage "https://kugu.ai/developers/cli/"
  url "https://github.com/kugu-ai/kugu-cli/releases/download/v1.4.1/kuguai-cli-1.4.1.tgz"
  sha256 "d8347e91445066a7f32ccc6ffb5ab6a8675f9cbfa69658b80ca7ae30d96668d6"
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

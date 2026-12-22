class Kugu < Formula
  desc "Design 1320x2868 iPhone App Store screenshots from your terminal or MCP agent"
  homepage "https://kugu.ai/developers/cli/"
  url "https://github.com/kugu-ai/kugu-cli/releases/download/v1.5.0/kuguai-cli-1.5.0.tgz"
  sha256 "e4094583a90af380c3fcedf8f5dbfbc767c1c99f9af7f43b0dce41a62f32489c"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kugu --version")
    assert_match "582", shell_output("#{bin}/kugu estimate --json")
    guide = shell_output("#{bin}/kugu art-direction")
    assert_match "Custom v1", guide
    assert_match "plain backgrounds", guide
    assert_match "291", shell_output("#{bin}/kugu estimate --num-images 3 --json")
  end
end

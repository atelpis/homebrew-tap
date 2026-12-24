class Ctxtra < Formula
  desc "Add your instruction files and skills to coding-agent sessions"
  homepage "https://github.com/ctxtra/ctxtra"
  url "https://github.com/ctxtra/ctxtra/archive/refs/tags/v0.8.6.tar.gz"
  sha256 "ef2cfdd3b42c58f9825a5f0fdd46cda7e8a7375f0bcb8ce4a07229ce2209d73d"
  license "MIT"
  head "https://github.com/ctxtra/ctxtra.git", branch: "main"

  bottle do
    root_url "https://github.com/atelpis/homebrew-tap/releases/download/ctxtra-0.8.6"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "d794f10281b675a0771d6205eed01b84f5d5a8469ca05729b904aa5fc55ef4dc"
    sha256 cellar: :any,                 x86_64_linux: "6493e9b7e51ab3355bf2dd558fa75b268a9cd4e9d3a3a8783c5117b5c0d8aa7e"
  end

  depends_on "go" => :build

  conflicts_with "ctxtra-rc", because: "both install the `ctxtra` binary"

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=v#{version}"), "./cmd/ctxtra"
  end

  def caveats
    <<~EOS
      To add ctxtra's hooks to your agents:
        ctxtra onboard
      Before you uninstall ctxtra, remove them:
        ctxtra setup --remove
    EOS
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/ctxtra version").strip
    (testpath/"note.md").write "brew test note"
    system bin/"ctxtra", "binding", "add", "t", "--instruction", testpath/"note.md"
    assert_match "brew test note", shell_output("#{bin}/ctxtra context show #{testpath}")
  end
end

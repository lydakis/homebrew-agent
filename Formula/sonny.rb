class Sonny < Formula
  desc "Terminal coordinator for a daemon that hosts many durable AI agents"
  homepage "https://github.com/lydakis/agent"
  url "https://github.com/lydakis/agent/releases/download/v0.12.10/agent-0.12.10.tar.gz"
  sha256 "6e92778aa1094ab4ef1805bf5922927235f1f2595415baf3f3a9da3f24999655"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lydakis/agent.git", branch: "main"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "rust" => :build
  depends_on "lydakis/agent/agent"
  depends_on "ripgrep"

  on_linux do
    depends_on "pkgconf" => :build
    depends_on "alsa-lib"
  end

  def install
    system "cargo", "install", *std_cargo_args(path: "sonny")
    system "cargo", "install", *std_cargo_args(path: "voice")
  end

  test do
    assert_equal "sonny #{version}", shell_output("#{bin}/sonny --version").strip
    assert_equal "sonny-voice #{version}", shell_output("#{bin}/sonny-voice --version").strip
  end
end

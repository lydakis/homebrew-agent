class Sonny < Formula
  desc "Terminal coordinator for a daemon that hosts many durable AI agents"
  homepage "https://github.com/lydakis/agent"
  url "https://github.com/lydakis/agent/releases/download/v0.12.6/agent-0.12.6.tar.gz"
  sha256 "d43bd749479f5d5158eeab7067758583deb1aac7de7d5f3002593d52a7b371ce"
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

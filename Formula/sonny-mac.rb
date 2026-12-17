class SonnyMac < Formula
  desc "Native macOS workspace for Sonny leads and tasks"
  homepage "https://github.com/lydakis/agent"
  url "https://github.com/lydakis/agent/releases/download/v0.12.17/agent-0.12.17.tar.gz"
  sha256 "f1f946c82fdc9fea66005d5cd42f347c3ed74f9060792cef3a24d4dd656a6106"
  license any_of: ["MIT", "Apache-2.0"]

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "lydakis/agent/agent"
  depends_on "lydakis/agent/sonny"
  depends_on macos: :sequoia

  def install
    system "sonny/mac/package.sh", "--release", version.to_s, formula_opt_bin("sonny")/"sonny",
           formula_opt_bin("agent")/"agent", *std_swift_args
    libexec.install ".local/Sonny.app"
    (bin/"sonny-mac").write <<~SH
      #!/bin/bash
      exec /usr/bin/open "#{opt_libexec}/Sonny.app"
    SH
    (bin/"sonny-mac").chmod 0755
  end

  test do
    app = libexec/"Sonny.app"
    assert_path_exists app/"Contents/MacOS/Sonny"
    assert_path_exists Pathname((app/"Contents/Resources/AgentPath").read)
    assert_equal "sonny #{version}", shell_output("#{app}/Contents/Helpers/sonny --version").strip
    system "/usr/bin/codesign", "--verify", "--deep", "--strict", app
  end
end

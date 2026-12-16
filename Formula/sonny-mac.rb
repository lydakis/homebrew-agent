class SonnyMac < Formula
  desc "Native macOS workspace for Sonny leads and tasks"
  homepage "https://github.com/lydakis/agent"
  url "https://github.com/lydakis/agent/releases/download/v0.12.16/agent-0.12.16.tar.gz"
  sha256 "a6654a1562296287107f54f9ad0f98b8c60e3e98a9621110d2d49566da7717a3"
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

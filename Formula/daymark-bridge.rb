class DaymarkBridge < Formula
  desc "Connect local cameras and NVRs to Daymark"
  homepage "https://daymark.so"
  url "https://github.com/daymark-ai/bridge/releases/download/v0.3.0/daymark-bridge-0.3.0.tar.gz"
  sha256 "ab3b9556683e2843e78080f499b291c38448d84ad9681c880e9c2856f1f2aebc"
  license :cannot_represent

  depends_on "ffmpeg"
  depends_on "node@24"

  def install
    libexec.install Dir["*"]

    cd libexec do
      system Formula["node@24"].opt_bin/"npm", "ci", "--omit=dev"
    end

    (etc/"daymark-bridge").mkpath
    (var/"daymark-bridge").mkpath

    (bin/"daymark-bridge").write <<~EOS
      #!/bin/sh
      set -eu
      export PATH="#{Formula["node@24"].opt_bin}:#{Formula["ffmpeg"].opt_bin}:$PATH"
      export DAYMARK_CONFIG="${DAYMARK_CONFIG:-#{etc}/daymark-bridge/config.yaml}"
      export DAYMARK_STATE_DIR="${DAYMARK_STATE_DIR:-#{var}/daymark-bridge}"
      exec "#{Formula["node@24"].opt_bin}/node" "#{libexec}/dist/cli.js" "$@"
    EOS
    chmod 0755, bin/"daymark-bridge"
  end

  service do
    run [opt_bin/"daymark-bridge", "run"]
    keep_alive true
    working_dir var/"daymark-bridge"
    log_path var/"log/daymark-bridge.log"
    error_log_path var/"log/daymark-bridge.log"
  end

  def caveats
    <<~EOS
      Start Daymark Bridge as a background service:
        brew services start daymark-bridge

      Then configure your cameras and pair your phone:
        Setup wizard: http://127.0.0.1:8090/setup
        Pairing QR:   http://127.0.0.1:8090

      Config file: #{etc}/daymark-bridge/config.yaml
      State dir:   #{var}/daymark-bridge

      To run the local MCP stdio server for Claude Desktop or Cursor:
        daymark-bridge mcp
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/daymark-bridge --version")
    assert_match "daymark-bridge", shell_output("#{bin}/daymark-bridge --help")
  end
end

class Localtunnel < Formula
  desc "Exposes your localhost to the world for easy testing and sharing"
  homepage "https://theboroer.github.io/localtunnel-www/"
  url "https://registry.npmjs.org/localtunnel/-/localtunnel-2.0.2.tgz"
  sha256 "6fb76f0ac6b92989669a5b7bb519361e07301965ea1f5a04d813ed59ab2e0c34"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "a4f01254da04ca13f52d141ec6da06a73428987d10e503595209e9745c2df896"
  end

  depends_on "node"

  allow_network_access! [:build, :test]

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    # Suppress node warning during runtime
    ENV["NODE_NO_WARNINGS"] = "1"

    require "pty"
    require "socket"

    # Fake tunnel server, so the test does not depend on localtunnel.me
    tunnel = TCPServer.new("127.0.0.1", 0)
    server = TCPServer.new("127.0.0.1", 0)
    Thread.new do
      socket = server.accept
      socket.gets("\r\n\r\n")
      body = { id: "brew", ip: "127.0.0.1", port: tunnel.addr[1], url: "https://brew.localtunnel.me" }.to_json
      socket.write "HTTP/1.1 200 OK\r\nContent-Type: application/json\r\n" \
                   "Content-Length: #{body.bytesize}\r\nConnection: close\r\n\r\n#{body}"
      socket.close
    end

    stdout, _stdin, _pid = PTY.spawn("#{bin}/lt --port #{free_port} --host http://127.0.0.1:#{server.addr[1]}")
    assert_match "your url is: https://brew.localtunnel.me", stdout.readline
    # `lt` opens the tunnel connection to the address the server returned
    tunnel.accept.close

    assert_match version.to_s, shell_output("#{bin}/lt --version")
  end
end

class Nogon < Formula
  desc "Self-hosted search engine for your browsing history"
  homepage "https://nogon.eu/"
  url "https://github.com/asciimoo/nogon/archive/refs/tags/v0.23.0.tar.gz"
  sha256 "caabb15349dc06a6c9e4ddc8cd0a5605851ea4eacb15835797a0c57be17eaf5c"
  license "AGPL-3.0-or-later"
  head "https://github.com/asciimoo/nogon.git", branch: "master"

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "d8271730ad64c22eb12ffe274c9607ce90b4dcde132700ae264b76d21f11cad0"
  end

  depends_on "go" => :build
  depends_on "node" => :build

  deny_network_access!

  def fetch
    system "go", "mod", "download"
    system "npm", "ci", "--workspaces", "--include=optional"
  end

  def install
    system "npm", "--offline", "run", "build", "--workspace=@nogon/app"
    (buildpath/"server/static/app").install Dir["webui/app/build/*"]

    ENV["CGO_ENABLED"] = "1" if OS.linux?
    ENV["GOPROXY"] = "off"
    system "go", "build", *std_go_args
    generate_completions_from_executable(bin/"nogon", "completion")
  end

  def caveats
    <<~CAVEATS
      The hister command has been renamed to nogon. Update scripts that call hister.
      If you ran Hister as a Homebrew service, run `brew services restart nogon` after upgrading.
    CAVEATS
  end

  service do
    # Keep the existing service identity and data directory on upgrade.
    name macos: "sh.brew.hister", linux: "sh.brew.hister"
    run [opt_bin/"nogon", "listen"]
    keep_alive true
    environment_variables HISTER_DATA_DIR: var/"hister"
    log_path var/"log/hister.log"
    error_log_path var/"log/hister.log"
    working_dir var/"hister"
  end

  test do
    require "yaml"

    ENV["HISTER_DATA_DIR"] = testpath/"data"
    assert_match version.to_s, shell_output("#{bin}/nogon --version")

    config = testpath/"nogon.yml"
    system bin/"nogon", "config", "create", "--full", config
    assert_match "app:", config.read

    documents = testpath/"documents"
    documents.mkpath
    (documents/"note.md").write "Homebrew test document"
    (documents/"ignored.txt").write "Excluded by the file type filter"

    config_data = YAML.safe_load(config.read)
    config_data["indexer"]["directories"] = [{ "path" => documents.to_s, "filetypes" => ["md"] }]
    config.atomic_write config_data.to_yaml

    assert_equal "note.md\n", shell_output("#{bin}/nogon --config #{config} list-files --relative")
  end
end

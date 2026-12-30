{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    # Development tools
    basedpyright
    chromium
    clang
    claude-code
    dbeaver-bin
    deno
    direnv
    dotnet-sdk_9
    flyctl
    git-filter-repo
    helix
    jsonnet
    just
    libclang
    nodejs_24
    nuget
    opencode
    playwright-driver.browsers
    pnpm
    prisma-engines_7
    pyright
    python313
    python313Packages.pip
    rustup
    typescript-language-server
    uv
    zig
    zulu

    # gossip glomers
    openjdk
    graphviz
    gnuplot
    maelstrom-clj
  ];

  environment.variables = {
    PLAYWRIGHT_BROWSERS_PATH = "${pkgs.playwright-driver.browsers}";
    PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD = "true";
    PUPPETEER_SKIP_DOWNLOAD = "1"; # Skip downloading Chromium for Puppeteer
    PUPPETEER_EXECUTABLE_PATH = "${pkgs.chromium}/bin/chromium"; # Use system Chromium

    PRISMA_SCHEMA_ENGINE_BINARY = "${pkgs.prisma-engines}/bin/schema-engine";
    PRISMA_QUERY_ENGINE_BINARY = "${pkgs.prisma-engines}/bin/query-engine";
    PRISMA_QUERY_ENGINE_LIBRARY = "${pkgs.prisma-engines}/lib/libquery_engine.node";
    PRISMA_FMT_BINARY = "${pkgs.prisma-engines}/bin/prisma-fmt";

    LIBCLANG_PATH = "${pkgs.libclang.lib}/lib";

    BINDGEN_EXTRA_CLANG_ARGS = builtins.concatStringsSep " " [
      (builtins.readFile "${pkgs.clang}/nix-support/cc-cflags")
      (builtins.readFile "${pkgs.clang}/nix-support/libc-cflags")
      (builtins.readFile "${pkgs.clang}/nix-support/libcxx-cxxflags")
    ];
  };
}

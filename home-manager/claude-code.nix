{ pkgs, primaryUser, ... }:
let
  rex = pkgs.writeShellScriptBin "rex" ''
    exec "/Applications/Rex Beta.app/Contents/Helpers/Rex Server.rex/Contents/MacOS/rex" "$@"
  '';
in
{
  home.packages = [ rex ];

  programs.claude-code = {
    enable = true;

    package = pkgs.claude-code;

    skills.rex = ''
      ---
      name: rex
      description: Use the rex CLI to manage Rex sessions, open tabs, arrange panes, run commands, inspect terminal output, and control connected Rex apps.
      metadata:
        rex-stub: "2"
      ---
      <!-- Installed by "rex skill setup". Remove it with "rex skill remove". -->

      Run `rex __internal skill` and follow the guide it prints. The guide comes from
      the installed Rex CLI, so it describes the commands available in that version.

      If the command fails, the installed Rex version predates the guide. Start with
      `rex whoami --json`, then use `rex --help` and `rex COMMAND --help`.
    '';

    mcpServers = {
      chrome-devtools = {
        command = "bunx";
        args = [
          "chrome-devtools-mcp@latest"
          "--channel=beta"
          "--autoConnect"
        ];
      };
      omp-instances = {
        command = "${pkgs.bun}/bin/bun";
        args = [
          "/Users/${primaryUser}/.local/share/omp-instances-control-plane/packages/mcp-server/src/server.ts"
        ];
      };
    };

    settings = {
      autoCompactWindow = 400000;
      autoUpdaterStatus = "disabled";
      defaultMode = "auto";

      env = {
        CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS = 1;
      };

      hooks = {
        SessionStart = [
          {
            hooks = [
              {
                type = "command";
                command = "/bin/sh -c 'rex __internal session-start --agent claude 2>/dev/null || true'";
                timeout = 5;
              }
            ];
          }
        ];
      };

      permissions = {
        allow = [
          "Bash(bun tsc:*)"
          "Bash(gh api:*)"
          "Bash(gh issue list:*)"
          "Bash(gh issue view:*)"
          "Bash(gh pr list:*)"
          "Bash(gh pr view:*)"
          "Bash(gh repo view:*)"
          "Bash(jj diff:*)"
          "Bash(jj log:*)"
          "Bash(jj op log:*)"
          "Bash(jj show:*)"
          "Bash(jj status:*)"
          "Bash(mix compile:*)"
          "Bash(mix credo:*)"
          "Bash(mix deps.get:*)"
          "Bash(mix format:*)"
          "Bash(mix hex.info:*)"
          "Bash(mix test:*)"
          "Bash(mix usage_rules:*)"
          "Bash(nix build *)"
          "Bash(nix derivation *)"
          "Bash(nix eval *)"
          "Bash(nix flake *)"
          "Bash(nix fmt)"
          "Bash(nix path-info *)"
          "Bash(nix search *)"
          "Bash(nix show-derivation *)"
          "Bash(nix-store *)"
          "Bash(npm view:*)"
          "Read(//nix/store/**)"
          "WebFetch(domain:api.github.com)"
          "WebFetch(domain:gist.github.com)"
          "WebFetch(domain:github.com)"
          "WebFetch(domain:hex.pm)"
          "WebFetch(domain:hexdocs.pm)"
          "WebFetch(domain:npmjs.com)"
          "WebFetch(domain:raw.githubusercontent.com)"
          "WebFetch(domain:svelte.dev)"
          "WebSearch"
          "mcp__chrome-devtools__*"
          "mcp__omp-instances__*"
        ];
      };
    };
  };
}

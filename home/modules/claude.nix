{ pkgs, inputs, ... }:

let
  pluginDirs = [
    "${inputs.claude-plugins-official}/plugins/skill-creator"
    "${inputs.claude-plugins-official}/plugins/frontend-design"
    "${inputs.claude-plugins-official}/plugins/security-guidance"
    "${inputs.impeccable}/plugin"
    "${inputs.claude-plugins-official}/external_plugins/context7"
  ];

  pluginFlags = builtins.concatStringsSep " " (map (d: "--plugin-dir ${d}") pluginDirs);

  claude = pkgs.writeShellScriptBin "claude" ''
    exec ${pkgs.unstable.claude-code}/bin/claude ${pluginFlags} "$@"
  '';

  statusline = pkgs.writeShellApplication {
    name = "claude-statusline";
    runtimeInputs = with pkgs; [
      jq
      coreutils
    ];
    text = ''
      input=$(cat)

      color() {
        if (( $1 >= 80 )); then printf '\e[31m'
        elif (( $1 >= 50 )); then printf '\e[33m'
        else printf '\e[32m'
        fi
      }

      bar() {
        local filled=$(( ($1 + 5) / 10 )) out="" i
        for (( i = 0; i < 10; i++ )); do
          if (( i < filled )); then out+="▰"; else out+="▱"; fi
        done
        printf '%s' "$out"
      }

      segment() {
        local label=$1 window=$2 fmt=$3 pct reset
        pct=$(jq -r ".rate_limits.$window.used_percentage // empty" <<<"$input")
        reset=$(jq -r ".rate_limits.$window.resets_at // empty" <<<"$input")
        if [[ -z $pct ]]; then
          printf '\e[2m%s --\e[0m' "$label"
          return
        fi
        local int=''${pct%.*}
        printf '%s %s%s %3d%%\e[0m \e[2m↻ %s\e[0m' \
          "$label" "$(color "$int")" "$(bar "$int")" "$int" "$(date -d "@$reset" +"$fmt")"
      }

      printf '%s  \e[2m│\e[0m  %s\n' \
        "$(segment 5h five_hour '%H:%M')" \
        "$(segment 7d seven_day '%a %d/%m %H:%M')"
    '';
  };

  settings = pkgs.writeText "claude-settings.json" (
    builtins.toJSON {
      statusLine = {
        type = "command";
        command = "${statusline}/bin/claude-statusline";
      };
      permissions.allow = [ ];
      enabledPlugins = { };
      skipAutoPermissionPrompt = true;
      defaultPermissionMode = "auto";
    }
  );
in
{
  home.packages = [
    claude
    pkgs.nodejs
    pkgs.python3
  ];

  home.file.".claude/settings.json".source = settings;
}

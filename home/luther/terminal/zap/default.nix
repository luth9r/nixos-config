{ ... }:

{
  programs.zap = {
    enable = true;
    enableFishIntegration = true;

    settings = {
      add_newline = true;

      format = "[╭─](dimmed white) $directory$git_branch$git_commit$git_state$git_status$zig_lang$python$golang$rust$nodejs$dotnet$java$c$lua$nix$docker$cmd_duration\n[╰─](dimmed white) $character";

      directory = {
        style = "bold blue";
        truncation_length = 3;
        truncate_to_repo = true;
        format = "[$path]($style) ";
      };

      git_branch = {
        style = "bold magenta";
        symbol = "󰘬 ";
        truncation_length = 20;
        truncation_symbol = "…";
        format = "[$symbol$branch(:$remote_branch)]($style) ";
      };

      git_commit = {
        style = "bold green";
        commit_hash_length = 7;
        only_detached = true;
        tag_symbol = "  ";
        tag_disabled = false;
        format = "[\\($hash$tag\\)]($style) ";
      };

      git_state = {
        style = "bold yellow";
        format = "\\([$state( $progress_current/$progress_total)]($style)\\) ";
      };

      git_status = {
        style = "bold red";
        format = "([\\[$all_status$ahead_behind\\]]($style) )";
      };

      zig_lang = {
        style = "bold yellow";
        symbol = "↯ ";
        format = "[$symbol]($style)";
      };

      cmd_duration = {
        min_time = 1000;
        style = "dimmed yellow";
        format = "[$duration]($style) ";
      };

      character = {
        format = "$symbol ";
        success_symbol = "[λ](bold cyan)";
        error_symbol = "[λ](bold red)";
      };
    };
  };
}

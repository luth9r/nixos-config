# Declarative VS Code Configuration with C#, Zig, Web, Docker, and Git extensions
{ pkgs, vars, ... }:

let
  dotnet-combined = with pkgs.dotnetCorePackages; combinePackages [
    sdk_8_0
    sdk_9_0
    sdk_10_0
  ];
in
{
  programs.vscode = {
    enable = true;
    package = pkgs.vscode.override {
      commandLineArgs = "--password-store=kwallet6";
    };

    # Declarative extension installation from nixpkgs marketplace
    profiles.default.extensions = with pkgs.vscode-extensions; [
      # Zig Development & Debugging
      ziglang.vscode-zig
      vadimcn.vscode-lldb

      # Markdown
      yzhang.markdown-all-in-one
      shd101wyy.markdown-preview-enhanced

      # C# & .NET Development
      ms-dotnettools.csharp
      ms-dotnettools.csdevkit
      ms-dotnettools.vscode-dotnet-runtime
      csharpier.csharpier-vscode

      # Git & Collaboration
      eamodio.gitlens
      github.vscode-pull-request-github

      # Containers & Docker
      ms-azuretools.vscode-docker

      # Web, Frontend, React & TypeScript
      esbenp.prettier-vscode
      dbaeumer.vscode-eslint
      bradlc.vscode-tailwindcss
      formulahendry.auto-rename-tag
      formulahendry.auto-close-tag
      christian-kohler.path-intellisense
      yoavbls.pretty-ts-errors
      styled-components.vscode-styled-components
      prisma.prisma
      mikestead.dotenv
      humao.rest-client
      ritwickdey.liveserver
      biomejs.biome

      # JSON, YAML & Configs
      redhat.vscode-yaml
      tamasfe.even-better-toml

      # Utilities, Linting & Nix
      usernamehw.errorlens
      streetsidesoftware.code-spell-checker
      jnoortheen.nix-ide
      gruntfuggly.todo-tree

      # Theming & Icons matching minimalist rice
      pkief.material-icon-theme
      zhuangtongfa.material-theme
    ];

    # Settings deeply synced with system Rice and preferences
    profiles.default.userSettings = {
      # Font and Editor UI
      "editor.fontFamily" = "'${vars.font}', 'monospace'";
      "editor.fontSize" = 13;
      "editor.lineHeight" = 1.6;
      "editor.fontLigatures" = true;
      "editor.cursorBlinking" = "smooth";
      "editor.cursorSmoothCaretAnimation" = "on";
      "editor.smoothScrolling" = true;
      "editor.renderWhitespace" = "selection";
      "editor.bracketPairColorization.enabled" = true;
      "editor.guides.bracketPairs" = true;
      "editor.minimap.enabled" = false;

      # Formatting & Autosave
      "editor.formatOnSave" = true;
      "editor.formatOnPaste" = true;
      "editor.defaultFormatter" = "esbenp.prettier-vscode";

      "[zig]" = {
        "editor.defaultFormatter" = "ziglang.vscode-zig";
        "editor.formatOnSave" = true;
        "editor.tabSize" = 4;
        "editor.insertSpaces" = true;
      };
      "zig.path" = "${pkgs.zig}/bin/zig";
      "zig.zls.path" = "${pkgs.zls}/bin/zls";
      "zig.zls.enabled" = true;
      "zig.formattingProvider" = "zls";
      "lldb.executable" = "${pkgs.lldb}/bin/lldb";

      # C# Specific settings (CSharpier Formatter & .NET SDK integration)
      "[csharp]" = {
        "editor.defaultFormatter" = "csharpier.csharpier-vscode";
        "editor.formatOnSave" = true;
        "editor.tabSize" = 4;
      };
      "csharpier.dev.useCustomPath" = true;
      "csharpier.dev.customPath" = "${pkgs.csharpier}/bin";
      "csharp.inlayHints.enableInlayHintsForImplicitObjectCreation" = true;
      "csharp.inlayHints.enableInlayHintsForImplicitVariableTypes" = true;
      "dotnet.projects.enableFileBasedPrograms" = false;
      "dotnetAcquisitionExtension.existingDotnetPath" = [
        {
          "extensionId" = "ms-dotnettools.csharp";
          "path" = "${dotnet-combined}/bin/dotnet";
        }
        {
          "extensionId" = "ms-dotnettools.csdevkit";
          "path" = "${dotnet-combined}/bin/dotnet";
        }
      ];

      "editor.tabSize" = 2;

      # Web / Frontend formatters & React / TypeScript setup
      "[html]" = { "editor.defaultFormatter" = "esbenp.prettier-vscode"; "editor.tabSize" = 2; };
      "[css]" = { "editor.defaultFormatter" = "esbenp.prettier-vscode"; "editor.tabSize" = 2; };
      "[scss]" = { "editor.defaultFormatter" = "esbenp.prettier-vscode"; "editor.tabSize" = 2; };
      "[javascript]" = { "editor.defaultFormatter" = "esbenp.prettier-vscode"; "editor.tabSize" = 2; };
      "[javascriptreact]" = { "editor.defaultFormatter" = "esbenp.prettier-vscode"; "editor.tabSize" = 2; };
      "[typescript]" = { "editor.defaultFormatter" = "esbenp.prettier-vscode"; "editor.tabSize" = 2; };
      "[typescriptreact]" = { "editor.defaultFormatter" = "esbenp.prettier-vscode"; "editor.tabSize" = 2; };
      "[json]" = { "editor.defaultFormatter" = "esbenp.prettier-vscode"; "editor.tabSize" = 2; "editor.formatOnSave" = false; };
      "[jsonc]" = { "editor.defaultFormatter" = "esbenp.prettier-vscode"; "editor.tabSize" = 2; "editor.formatOnSave" = false; };

      # Prevent reopening ghost/dirty tabs on startup
      "files.hotExit" = "off";

      # React & Web Development Enhancements
      "emmet.includeLanguages" = {
        "javascript" = "javascriptreact";
        "typescript" = "typescriptreact";
      };
      "js/ts.updateImportsOnFileMove.enabled" = "always";
      "js/ts.suggest.autoImports" = true;
      "tailwindCSS.includeLanguages" = {
        "javascript" = "javascriptreact";
        "typescript" = "typescriptreact";
      };

      # Integrated Terminal: Fish shell & JetBrainsMono font
      "terminal.integrated.defaultProfile.linux" = "fish";
      "terminal.integrated.fontFamily" = "${vars.font}";
      "terminal.integrated.fontSize" = 13;
      "terminal.integrated.smoothScrolling" = true;

      # Window & Minimalist Rice Styling
      "window.titleBarStyle" = "custom";
      "window.dialogStyle" = "custom";
      "window.menuBarVisibility" = "toggle";
      "workbench.iconTheme" = "material-icon-theme";
      "workbench.colorTheme" = "One Dark Pro Darker";
      "workbench.startupEditor" = "none";

      # Telemetry & Auto-updates disabled (extensions are managed declaratively by Nix)
      "telemetry.telemetryLevel" = "off";
      "update.mode" = "none";
      "extensions.autoUpdate" = false;
      "extensions.autoCheckUpdates" = false;

      # Biome LSP binary & JSON Schemas
      "biome.lsp.bin" = "${pkgs.biome}/bin/biome";
      "json.schemaDownload.enable" = true;
      "json.schemaDownload.trustedDomains" = {
        "https://schemastore.azurewebsites.net/" = true;
        "https://raw.githubusercontent.com/microsoft/vscode/" = true;
        "https://raw.githubusercontent.com/devcontainers/spec/" = true;
        "https://www.schemastore.org/" = true;
        "https://json.schemastore.org/" = true;
        "https://json-schema.org/" = true;
        "https://developer.microsoft.com/json-schemas/" = true;
        "https://biomejs.dev" = true;
      };

      # Nix Language Support
      "[nix]" = { "editor.tabSize" = 2; };
      "nix.enableLanguageServer" = true;
      "nix.serverPath" = "nil";

      # ErrorLens, Spell Checker & Todo Tree
      "errorLens.gutterIconsEnabled" = true;
      "errorLens.followCursor" = "closestProblem";
      "cSpell.language" = "en,ru";
      "todo-tree.general.tags" = [
        "BUG"
        "HACK"
        "FIXME"
        "TODO"
        "NOTE"
      ];
    };

    # Keybindings (Visual Studio C# standard binds)
    profiles.default.keybindings = [
      {
        "key" = "ctrl+k ctrl+d";
        "command" = "editor.action.formatDocument";
        "when" = "editorHasDocumentFormattingProvider && editorTextFocus && !editorReadonly && !inCompositeEditor";
      }
      {
        "key" = "ctrl+k ctrl+f";
        "command" = "editor.action.formatSelection";
        "when" = "editorHasDocumentSelectionFormattingProvider && editorHasSelection && editorTextFocus && !editorReadonly";
      }
      {
        "key" = "ctrl+r ctrl+r";
        "command" = "editor.action.rename";
        "when" = "editorHasRenameProvider && editorTextFocus && !editorReadonly";
      }
      {
        "key" = "ctrl+d";
        "command" = "editor.action.copyLinesDownAction";
        "when" = "editorTextFocus && !editorReadonly";
      }
    ];
  };

  # Declaratively pass Electron flags to VS Code (KDE KWallet 6 integration)
  xdg.configFile."code-flags.conf".text = ''
    --password-store=kwallet6
  '';
}

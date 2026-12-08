# Declarative Floorp Configuration with Dynamic Matugen Rice Theming
{ pkgs, vars, ... }:

{
  home.packages = with pkgs; [
    floorp-bin
  ];

  # Floorp uses ~/.floorp for profiles (Firefox fork)
  home.file.".floorp/default/user.js".text = ''
    // Allow custom CSS stylesheets (userChrome.css and userContent.css)
    user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);
    user_pref("svg.context-properties.content.enabled", true);

    // Dark theme configuration
    user_pref("extensions.activeThemeID", "firefox-compact-dark@mozilla.org");
    user_pref("browser.theme.dark-private-windows", true);
    user_pref("browser.theme.toolbar-theme", 0);

    // UI and Content Scaling
    user_pref("layout.css.devPixelsPerPx", "1.15");

    // Force KDE Dolphin file picker via XDG Desktop Portal
    user_pref("widget.use-xdg-desktop-portal.file-picker", 1);
    user_pref("widget.use-xdg-desktop-portal.mime-handler", 1);
    user_pref("widget.use-xdg-desktop-portal.settings", 1);
    user_pref("widget.use-xdg-desktop-portal.location", 1);
    user_pref("widget.use-xdg-desktop-portal.open-uri", 1);
  '';

  home.file.".floorp/profiles.ini".text = ''
    [General]
    StartWithLastProfile=1
    Version=2

    [Profile0]
    Default=1
    IsRelative=1
    Name=Default
    Path=default
  '';

  # userChrome.css imports dynamic Matugen colors from colors.css with fallback defaults
  home.file.".floorp/default/chrome/userChrome.css".text = ''
    @import "colors.css";

    :root {
      --rice-bg: ${vars.colorBg};
      --rice-surface: ${vars.colorSurface};
      --rice-elevated: ${vars.colorBgAlt};
      --rice-border: ${vars.colorBorder};
      --rice-fg: ${vars.colorFg};
      --rice-fg-muted: ${vars.colorFgMuted};
      --rice-accent: ${vars.colorAccent};
      --rice-accent-fg: ${vars.colorAccentFg};

      --toolbar-bgcolor: var(--rice-bg) !important;
      --toolbar-color: var(--rice-fg) !important;
      --toolbar-field-background-color: var(--rice-surface) !important;
      --toolbar-field-color: var(--rice-fg) !important;
      --toolbar-field-border-color: var(--rice-border) !important;
      --toolbar-field-focus-background-color: var(--rice-elevated) !important;
      --toolbar-field-focus-color: var(--rice-fg) !important;
      --toolbar-field-focus-border-color: var(--rice-accent) !important;
      --tab-selected-bgcolor: var(--rice-elevated) !important;
      --tab-selected-textcolor: var(--rice-accent) !important;
      --lwt-accent-color: var(--rice-bg) !important;
      --lwt-text-color: var(--rice-fg) !important;
      --lwt-selected-tab-background-color: var(--rice-elevated) !important;
      --arrowpanel-background: var(--rice-surface) !important;
      --arrowpanel-color: var(--rice-fg) !important;
      --arrowpanel-border-color: var(--rice-border) !important;
      --panel-separator-color: var(--rice-border) !important;
      --autocomplete-popup-background: var(--rice-surface) !important;
      --autocomplete-popup-color: var(--rice-fg) !important;
      --in-content-page-background: var(--rice-bg) !important;
      --in-content-page-color: var(--rice-fg) !important;
    }

    #main-window, #navigator-toolbox, #TabsToolbar, #nav-bar {
      background-color: var(--rice-bg) !important;
      border-color: var(--rice-border) !important;
      color: var(--rice-fg) !important;
    }

    #navigator-toolbox {
      border-bottom: 1px solid var(--rice-border) !important;
    }

    #urlbar, #searchbar {
      border-radius: ${toString vars.rounding}px !important;
    }

    #urlbar-background, #searchbar {
      background-color: var(--rice-surface) !important;
      border: 1px solid var(--rice-border) !important;
      border-radius: ${toString vars.rounding}px !important;
      box-shadow: none !important;
    }

    #urlbar[focused="true"] > #urlbar-background {
      background-color: var(--rice-elevated) !important;
      border-color: var(--rice-accent) !important;
    }

    .tabbrowser-tab {
      color: var(--rice-fg-muted) !important;
    }

    .tabbrowser-tab[selected="true"] {
      color: var(--rice-fg) !important;
    }

    .tabbrowser-tab[selected="true"] .tab-background,
    .tabbrowser-tab[visuallyselected="true"] .tab-background {
      background-color: var(--rice-elevated) !important;
      border-bottom: 2px solid var(--rice-accent) !important;
      border-radius: ${toString vars.rounding}px !important;
    }

    .tabbrowser-tab:hover:not([selected="true"]) .tab-background {
      background-color: var(--rice-surface) !important;
      border-radius: ${toString vars.rounding}px !important;
    }

    #floorp-vertical-tabs, #vertical-tabs-container {
      background-color: var(--rice-bg) !important;
      border-right: 1px solid var(--rice-border) !important;
    }

    #sidebar-box, #sidebar-header, #sidebar, #floorp-browser-sidebar-container, .floorp-sidebar-panel {
      background-color: var(--rice-bg) !important;
      color: var(--rice-fg) !important;
      border-color: var(--rice-border) !important;
    }

    #sidebar-header {
      border-bottom: 1px solid var(--rice-border) !important;
    }

    #floorp-status-bar, #status-bar {
      background-color: var(--rice-bg) !important;
      color: var(--rice-fg-muted) !important;
      border-top: 1px solid var(--rice-border) !important;
    }

    #PersonalToolbar {
      background-color: var(--rice-bg) !important;
      color: var(--rice-fg) !important;
      border-bottom: 1px solid var(--rice-border) !important;
    }

    #personal-bookmarks .bookmark-item {
      color: var(--rice-fg) !important;
    }

    menupopup, panelmultiview, .panel-subview-body {
      background-color: var(--rice-surface) !important;
      color: var(--rice-fg) !important;
      border: 1px solid var(--rice-border) !important;
      border-radius: ${toString vars.rounding}px !important;
    }

    menuitem:hover, menu:hover, .subviewbutton:hover {
      background-color: var(--rice-elevated) !important;
      color: var(--rice-accent) !important;
    }

    findbar {
      background-color: var(--rice-surface) !important;
      color: var(--rice-fg) !important;
      border: 1px solid var(--rice-border) !important;
      border-radius: ${toString vars.rounding}px !important;
    }
  '';

  home.file.".floorp/default/chrome/userContent.css".text = ''
    @import "colors.css";

    @-moz-document url("about:newtab"), url("about:home"), url("about:blank"), url-prefix("about:") {
      :root {
        --in-content-page-background: var(--rice-bg, ${vars.colorBg}) !important;
        --in-content-page-color: var(--rice-fg, ${vars.colorFg}) !important;
        --in-content-box-background: var(--rice-surface, ${vars.colorSurface}) !important;
        --in-content-box-border-color: var(--rice-border, ${vars.colorBorder}) !important;
        --in-content-primary-button-background: var(--rice-accent, ${vars.colorAccent}) !important;
        --in-content-primary-button-text-color: var(--rice-accent-fg, ${vars.colorAccentFg}) !important;
      }

      body, .activity-stream, .search-wrapper, #root, #app-root {
        background-color: var(--rice-bg, ${vars.colorBg}) !important;
        color: var(--rice-fg, ${vars.colorFg}) !important;
      }

      .search-inner-wrapper, .search-handoff-button, input[type="search"], input[type="text"] {
        background-color: var(--rice-surface, ${vars.colorSurface}) !important;
        color: var(--rice-fg, ${vars.colorFg}) !important;
        border: 1px solid var(--rice-border, ${vars.colorBorder}) !important;
        border-radius: ${toString vars.rounding}px !important;
        box-shadow: none !important;
      }

      .search-handoff-button:hover, .search-inner-wrapper:hover {
        background-color: var(--rice-elevated, ${vars.colorBgAlt}) !important;
        border-color: var(--rice-accent, ${vars.colorAccent}) !important;
      }

      .top-site-button .title {
        color: var(--rice-fg-muted, ${vars.colorFgMuted}) !important;
      }

      .card-outer, .section-title {
        background-color: var(--rice-surface, ${vars.colorSurface}) !important;
        border-color: var(--rice-border, ${vars.colorBorder}) !important;
        color: var(--rice-fg, ${vars.colorFg}) !important;
      }
    }
  '';
}

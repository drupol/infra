{
  den.aspects.dev = {
    homeManager =
      {
        config,
        lib,
        pkgs,
        ...
      }:
      let
        oxfmt.external = {
          arguments = [
            "--stdin-filepath"
            "{buffer_path}"
          ];

          command = lib.getExe pkgs.oxfmt;
        };
        tasksSettingsJsonc = [
          {
            # args = [ ];
            # Current working directory, defaults to current project root.
            # cwd = "/path/to/working/directory";
            allow_concurrent_runs = false;
            command = lib.getExe pkgs.pedantix;
            # One of: "never", "always", "on_success".
            hide = "never";
            label = "Pedantix";
            # One of: "always", "no_focus", "never".
            reveal = "always";
            # One of: "none", "all", "current".
            save = "none";
            # Shell configuration.
            shell = "system";
            # Whether to show the command line.
            show_command = true;
            # Whether to show the task summary.
            show_summary = true;
            # tags = [ ];
          }
          {
            # args = [ ];
            # Current working directory, defaults to current project root.
            # cwd = "/path/to/working/directory";
            allow_concurrent_runs = false;
            command = "nix fmt -- --no-cache";
            # One of: "never", "always", "on_success".
            hide = "never";
            label = "Nix FMT";
            # One of: "always", "no_focus", "never".
            reveal = "always";
            # One of: "none", "all", "current".
            save = "none";
            # Shell configuration.
            shell = "system";
            # Whether to show the command line.
            show_command = true;
            # Whether to show the task summary.
            show_summary = true;
            # tags = [ ];
          }
        ];
        userSettings = {
          auto_update = false;

          autosave = {
            after_delay = {
              milliseconds = 1000;
            };
          };

          base_keymap = "VSCode";
          buffer_font_family = "Aporetic Sans Mono";

          buffer_font_features = {
            calt = true;
          };

          buffer_font_size = 16;
          cli_default_open_behavior = "new_window";

          edit_predictions = {
            disabled_globs = [
              "**/.env*"
              "**/*.pem"
              "**/*.key"
              "**/*.cert"
              "**/*.crt"
              "**/secrets.yml"
            ];

            provider = "copilot";
          };

          ensure_final_newline_on_save = true;

          file_scan_exclusions = [
            "_build"
            ".vscode"
            ".lexical"
            ".elixir_ls"
            ".coverage"
            ".venv"
            ".pytest_cache/"
            ".mypy_cache/"
            ".ruff_cache"
            ".git/"
            ".idea"
            "**/__pycache__"
            "node_modules"
            "test_db.sql"
            ".ropeproject"
            ".expert"
          ];

          file_types = {
            Dockerfile = [ "*Containerfile*" ];
          };

          format_on_save = "off";

          git = {
            branch_picker = {
              show_author_name = true;
            };

            git_gutter = "tracked_files";

            inline_blame = {
              enabled = true;
              show_commit_summary = true;
            };
          };

          icon_theme = {
            dark = "Material Icon Theme";
            light = "Material Icon Theme";
            mode = "system";
          };

          inlay_hints = {
            enabled = true;
          };

          languages = {
            CSS = {
              formatter = oxfmt;
            };

            JSON = {
              formatter = oxfmt;
            };

            JSONC = {
              formatter = oxfmt;
            };

            JavaScript = {
              formatter = oxfmt;
            };

            Markdown = {
              formatter = oxfmt;
            };

            Nix = {
              formatter = [
                {
                  external = {
                    arguments = [
                      "--quiet"
                      "-"
                    ];

                    command = lib.getExe pkgs.nixfmt-rs;
                  };
                }
              ];

              language_servers = [
                "nixd"
                "!nil"
              ];

              show_edit_predictions = true;
            };

            TSX = {
              formatter = oxfmt;
            };

            TypeScript = {
              formatter = oxfmt;
            };

            Typst = {
              formatter = {
                language_server = {
                  name = "tinymist";
                };
              };

              show_edit_predictions = true;
            };

            YAML = {
              formatter = oxfmt;
            };
          };

          load_direnv = "direct";

          lsp = {
            nixd = {
              binary.path = lib.getExe pkgs.nixd;
            };

            tinymist = {
              binary.path = lib.getExe pkgs.tinymist;

              initialization_options = {
                preview = {
                  background = {
                    enabled = true;
                  };
                };
              };

              settings = {
                exportPdf = "onSave";
                formatterMode = "typstyle";
                outputPath = "$root/$name";
              };
            };

            typos = {
              binary.path = lib.getExe pkgs.typos-lsp;
            };
          };

          preview_tabs = {
            enable_preview_from_file_finder = true;
            enabled = true;
          };

          project_panel = {
            dock = "left";
          };

          show_edit_predictions = true;

          smooth_cursor = {
            duration = 150;
            enabled = true;
          };

          sticky_scroll = {
            enabled = true;
          };

          tab_size = 2;

          tabs = {
            file_icons = true;
            git_status = true;
          };

          telemetry = {
            diagnostics = false;
            metrics = false;
          };

          terminal = {
            env = {
              EDITOR = "gram --wait";
              VISUAL = "gram --wait";
            };

            shell = {
              with_arguments = {
                args = [
                  "--interactive"
                  "--login"
                ];

                program = lib.getExe config.programs.fish.package;
              };
            };
          };

          theme = {
            dark = "Zedokai Darker Classic";
            light = "Zedokai Light";
            mode = "system";
          };

          ui_font_family = "Aporetic Sans Mono";
          ui_font_size = 16;

          wrap_guides = [
            80
            120
          ];
        };
      in
      {
        home = {
          file = {
            ".config/gram/settings.jsonc" = {
              recursive = true;
              text = builtins.toJSON userSettings;
            };

            ".config/gram/tasks.jsonc" = {
              recursive = true;
              text = builtins.toJSON tasksSettingsJsonc;
            };
          };

          packages = with pkgs; [
            gram
          ];
        };
      };
  };
}

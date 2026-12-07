# Start zellij only in a ghostty terminal, aviod starting zellij in Zed and other editors.
if status is-interactive;
    and isatty stdin;
    and set -q GHOSTTY_RESOURCES_DIR;
    and not set -q ZELLIJ;
    and type -q zellij
    exec zellij attach -c
end

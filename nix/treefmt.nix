# Languages devfmt formats beyond its defaults (Nix, shell, just, TOML,
# Markdown, JSON, YAML).
_: {
  # templates/: the site's own Zola templates (the theme's are in rivet).
  perSystem.treefmt.devfmt.html.enable = true;
}

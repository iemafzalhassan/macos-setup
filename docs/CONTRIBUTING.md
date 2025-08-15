# Contributing

- Keep scripts idempotent (safe to run multiple times)
- Prefer readable bash over clever one‑liners
- Document any new tools in `scripts/bootstrap.sh`
- Use example configs under `zsh/` and `neovim/`—do not commit your personal secrets
- Test by running `:Lazy sync` in Neovim after changes

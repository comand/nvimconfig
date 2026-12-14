return require("config.site_lsp").extend("ruff", {
  root_markers = {'.git', 'ruff.toml', 'pyproject.toml' },
  on_attach = function(client, _)
    client.server_capabilities.hoverProvider = false
  end,
  init_options = {
    settings = {
      lint = {
        select = {"E", "F", "UP", "B", "SIM"},
        ignore = {"E501"},
      },
    },
  },
})

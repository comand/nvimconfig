-- Merge optional site-specific LSP config (lua/config/site/lsp/<name>.lua) over a base config.
local M = {}

function M.extend(name, cfg)
  local modname = "config.site.lsp." .. name
  local ok, site = pcall(require, modname)
  if ok then
    return vim.tbl_deep_extend("force", cfg, site)
  end
  if not tostring(site):find("module '" .. modname .. "' not found", 1, true) then
    vim.notify("site LSP config for " .. name .. " failed: " .. tostring(site), vim.log.levels.WARN)
  end
  return cfg
end

return M

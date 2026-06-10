-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
local opt = vim.opt
opt.shiftwidth = 4

-- Suppress the annoying LSP inlay hint 'col out of range' error popup
local original_notify = vim.notify
vim.notify = function(msg, log_level, opts)
  if msg and msg:find("nvim.lsp.inlayhint") and msg:find("Invalid 'col'") then
    -- Catch the error and do nothing, effectively silencing it
    return
  end
  original_notify(msg, log_level, opts)
end

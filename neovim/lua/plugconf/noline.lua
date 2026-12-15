local M = {}

function M.setup()
  local Palette = require("palette")
  local Stl = require("plugconf.noline.statusline")
  local Tal = require("plugconf.noline.tabline")
  local Runner = require("plugconf.noline.runner")

  local function redraw()
    local palette = Palette.get(Palette.current())
    local color = {
      palette.red,
      palette.orange,
      palette.yellow,
      palette.green,
      palette.blue,
      palette.cyan,
      palette.purple,
    }
    Stl.redraw(palette, color)
    Tal.redraw(palette, color)
  end

  vim.o.showtabline = 2
  redraw()

  local id = vim.api.nvim_create_augroup("n_noline", {clear = true})

  vim.api.nvim_create_autocmd("ColorScheme", {
    group = id,
    pattern = "*",
    callback = redraw,
  })

  vim.api.nvim_create_autocmd({"BufEnter", "FileChangedShellPost", "FileType", "WinEnter"}, {
    group = id,
    pattern = "*",
    callback = function ()
      Stl.update()
      Tal.update()
    end,
  })

  vim.api.nvim_create_autocmd("User", {
    group = id,
    pattern = {"AsyncRunStart", "AsyncRunStop"},
    callback = function ()
      Tal.update()
    end,
  })

  vim.api.nvim_create_autocmd("User", {
    group = id,
    pattern = {"AsyncRunInterrupt"},
    callback = function ()
      Runner.interrupt()
      Tal.update()
    end,
  })
end

return M

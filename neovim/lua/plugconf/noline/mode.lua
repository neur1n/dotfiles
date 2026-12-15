local M = {}

local Component = require("noline.component")
local Edit = require("noline.edit")

local link_map = {
  ["n"]    = "N",
  ["no"]   = "N",
  ["nov"]  = "N",
  ["noV"]  = "N",
  ["no"] = "N",
  ["niI"]  = "N",
  ["niR"]  = "N",
  ["niV"]  = "N",
  ["nt"]   = "N",
  ["v"]    = "V",
  ["vs"]   = "V",
  ["V"]   =  "V",
  ["Vs"]  =  "V",
  [""]  =  "V",
  ["s"] =  "V",
  ["s"]   =  "V",
  ["S"]   =  "V",
  [""]  =  "V",
  ["i"]   =  "I",
  ["ic"]  =  "I",
  ["ix"]  =  "I",
  ["R"]   =  "R",
  ["Rc"]  =  "R",
  ["Rx"]  =  "R",
  ["Rv"]  =  "R",
  ["Rvc"] =  "R",
  ["Rvx"] =  "R",
  ["c"]   =  "C",
  ["cv"]  =  "C",
  ["r"]   =  "C",
  ["rm"]  =  "C",
  ["r?"]  =  "C",
  ["!"]   =  "C",
  ["t"]   =  "C",
}

local prev_mode

function M.highlight(force)
  local mode = link_map[vim.api.nvim_get_mode().mode] or "N"

  if force or mode ~= prev_mode then
    vim.api.nvim_set_hl(0, "NMode", {link = "NMode" .. mode})
    prev_mode = mode
  end
end

local shrink_threshold = 100

local special_type = {
  ["help"] = "HELP",
}

function M.get(l_decor, r_decor)
  local expr = ""
  local type = special_type[vim.o.filetype]

  if type ~= nil then
    expr = Component.decorate(type, l_decor, r_decor)
  else
    if vim.api.nvim_win_get_width(0) < shrink_threshold then
      expr = Edit.mode(Edit.default_mode_map.abbr, l_decor, r_decor)
    else
      expr = Edit.mode(Edit.default_mode_map.full, l_decor, r_decor)
    end
  end

  return expr
end

function M.multicursor()
  local mc = package.loaded["mcursor"]
  local mode = mc and mc.mode()
  if mode == "mcursor" then
    return "MC"
  elseif mode == "mcursor-follow" then
    return "MC="
  end
end

return M

local M = {}

local State = require("plugconf.noline.state")

local decorator = {
  {["left"] = "",  ["right"] = "", ["sep"] = "│"},
  {["left"] = "",  ["right"] = "", ["sep"] = "│"},
  {["left"] = "",  ["right"] = "", ["sep"] = "│"},
  {["left"] = "",  ["right"] = "", ["sep"] = "│"},
  {["left"] = "",  ["right"] = "", ["sep"] = ""},
  {["left"] = "",  ["right"] = "", ["sep"] = ""},
  {["left"] = "",  ["right"] = "", ["sep"] = ""},
  {["left"] = "",  ["right"] = "", ["sep"] = ""},
}

function M.get()
  local group = {}

  if (not State.stl_initialized) or (not State.tal_initialized) then
    group = decorator[math.random(#decorator)]
  end

  return group
end

return M

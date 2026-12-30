-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(35686188, "Tragedy", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Destroy all Defense Position monsters your opponent controls.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { where = "field", who = "opponent", kind = "monster", pos = "defense" }, n = { min = 1, max = 99, all = true } } }) end }
end)

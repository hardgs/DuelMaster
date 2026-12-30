-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(34351849, "Froggy Forcefield", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Destroy all Attack Position monsters your opponent controls.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { where = "field", who = "opponent", kind = "monster", pos = "attack" }, n = { min = 1, max = 99, all = true } } }) end }
end)

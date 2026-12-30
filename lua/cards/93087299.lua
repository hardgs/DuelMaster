-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(93087299, "Swords of Burning Light", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "destroy this card.", condition = function(g) return kit.check_cond(g, { t = "and", c = { { t = "control", who = "me", filter = { where = "field", who = "opponent", kind = "monster" }, n = { min = 0, max = 0 } }, { t = "control", who = "opponent", filter = { where = "field", who = "opponent", kind = "monster" }, n = { min = 5, max = 99, minOnly = true } } } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)

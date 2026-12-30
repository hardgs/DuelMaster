-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(25096909, "Simultaneous Equation Cannons", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "banish all cards they control.", operation = function(g) kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = { where = "field", who = "both", kind = "any" }, n = { min = 1, max = 99, all = true } } }) end }
end)

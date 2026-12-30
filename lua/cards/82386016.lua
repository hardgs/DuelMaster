-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(82386016, "The Big Cattle Drive", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Draw 1 card for each of those Monster Types you control.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", race = "Beast" }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)

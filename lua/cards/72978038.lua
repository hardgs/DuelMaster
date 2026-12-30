-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(72978038, "Raise Moon - The City that Never Sleeps", function(c)
  c:ignition{ range = { "monster" }, description = "draw 1 card.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
  c:activate{ range = { "hand" }, description = "Draw 1 card.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", race = "Spellcaster", names = { "raise moon" }, isXyz = true }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)

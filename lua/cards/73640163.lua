-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(73640163, "Penguin Cleric", function(c)
  c:ignition{ range = { "monster" }, description = "it gains 600 ATK until the end of the turn, and you gain 600 LP.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", names = { "penguin" } } }) end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 600, def = 0, dur = "end_turn" }) end }
end)

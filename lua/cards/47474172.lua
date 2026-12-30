-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(47474172, "Bayonater, the Baneful Barrel", function(c)
  c:ignition{ range = { "monster" }, description = "it loses 1000 ATK for each monster your opponent controls.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "monster", faceUp = true } }) end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = -1000, def = 0, dur = "end_turn" }) end }
end)

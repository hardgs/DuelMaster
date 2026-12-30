-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(96378317, "Tri-Brigade Rendezvous", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "they gain 700 ATK until the end of this turn.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 99 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", race = "Beast" } }) end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 700, def = 0, dur = "end_turn" }) end }
end)

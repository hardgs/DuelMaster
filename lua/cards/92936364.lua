-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(92936364, "Red Dragon Archfiend's Chains", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "those monsters lose 100 ATK for each card revealed, also their effects are negated.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "monster", isEffect = true } }) end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = -100, def = 0, dur = "end_turn" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(62530723, "World Legacy Whispers", function(c)
  c:activate{ range = { "set" }, speed = 3, description = "it gains 1000 ATK/DEF until the end of this turn.", condition = function(g) return kit.check_cond(g, { t = "chain" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster", levelMin = 5 } }) end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 1000, def = 1000, dur = "end_turn" }) end }
end)

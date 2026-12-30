-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(98931003, "Nanana", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "it gains 700 ATK/DEF until the end of this turn.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", level = 7 } }) end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 700, def = 700, dur = "end_turn" }) end }
end)

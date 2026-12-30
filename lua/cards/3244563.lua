-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(3244563, "Shield Spear", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "it gains 400 ATK/DEF until the end of this turn.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster", faceUp = true } }) end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 400, def = 400, dur = "end_turn" }) end }
end)

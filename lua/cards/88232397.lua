-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(88232397, "Skilled Brown Magician", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "This card gains 1500 ATK, and its Level is increased by 1.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", kind = "spell" }) end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "self" }, atk = 1500, def = 0, dur = "permanent" }) end }
end)

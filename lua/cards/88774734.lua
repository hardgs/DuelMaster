-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(88774734, "Galactic Spiral Dragon", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card in Defense Position, but banish it when it leaves the field.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "hand" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "defense" }) end }
end)

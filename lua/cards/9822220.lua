-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(9822220, "Lord of the Heavenly Prison", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can Special Summon this card from your hand, then, if you activated this effect while this card was revealed", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", kind = "spell" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

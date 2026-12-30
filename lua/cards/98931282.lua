-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(98931282, "Destiny HERO - Dreadnought Servant", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card from your hand", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "spelltrap", who = "both", kind = "spell", faceUp = true, names = { "destiny hero" } }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

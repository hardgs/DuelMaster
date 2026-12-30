-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(53481938, "Rokket Barrage", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon this card from your hand, also you cannot Special Summon from the Extra Deck for the rest of this turn, except DARK monsters.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:quick{ range = { "monster" }, speed = 2, description = "You can destroy this card, then Special Summon up to 1 \"Rokket\" monster each from your hand, Deck, GY, and/or banishment, except \"Rokket Barrage\".", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain" }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)

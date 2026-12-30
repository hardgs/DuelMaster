-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(77157846, "Shade the Obscure", function(c)
  c:ignition{ range = { "spell" }, description = "You can return this card to the hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

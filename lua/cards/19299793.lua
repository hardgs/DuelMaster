-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(19299793, "Red Lotus King, Flame Crime", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can inflict 400 damage to your opponent for each FIRE monster you control with different names.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "damage", n = 400, who = "opponent" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(54569495, "Marincess Crown Tail", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon this card from your hand, and if you do, the damage you take from that battle is halved.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

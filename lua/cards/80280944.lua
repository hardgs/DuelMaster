-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(80280944, "Giant Rex", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card, and if you do, this card gains 200 ATK for each of your banished Dinosaur monsters.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

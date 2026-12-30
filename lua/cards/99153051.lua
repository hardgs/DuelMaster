-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(99153051, "Ragnaraika the Evil Seed", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card (from your hand) by sending 1 Insect, Plant, or Reptile monster from your hand to the GY.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

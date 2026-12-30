-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(82243738, "Angel O1", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card (from your hand) by revealing 1 Level 7 or higher monster from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

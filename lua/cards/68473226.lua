-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(68473226, "Hardened Armed Dragon", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card (from your hand) by sending 1 Level 8 or higher monster from your hand to the Graveyard.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

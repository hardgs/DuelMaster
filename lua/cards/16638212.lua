-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(16638212, "D.D. Sprite", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card (from your hand) by banishing 1 face-up monster you control.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

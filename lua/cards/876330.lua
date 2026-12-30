-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(876330, "Dragunity Arma Mystletainn", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card from your hand by sending 1 face-up \"Dragunity\" monster you control to the Graveyard.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(2521011, "Brotherhood of the Fire Fist - Swallow", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card (from your hand) by sending 3 face-up \"Fire Formation\" Spell/Trap Cards you control to the Graveyard.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

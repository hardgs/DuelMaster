-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(65549080, "Mist Condor", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card from your hand by returning 1 face-up \"Mist Valley\" monster you control to the hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

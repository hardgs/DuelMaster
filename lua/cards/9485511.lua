-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(9485511, "U.A. Goalkeeper", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card (from your hand) by returning 1 \"U.A.\" monster you control to the hand, except \"U.A. Goalkeeper\".", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

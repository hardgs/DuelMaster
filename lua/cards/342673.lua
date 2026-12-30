-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(342673, "Dark Magician the Magician of Black Magic", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

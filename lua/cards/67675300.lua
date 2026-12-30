-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(67675300, "Snowdust Dragon", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card (from your hand) by removing 4 Ice Counters from anywhere on the field.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

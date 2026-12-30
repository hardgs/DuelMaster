-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(94136469, "Checksum Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card from your hand, then", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

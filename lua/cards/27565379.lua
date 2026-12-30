-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(27565379, "Battlewasp - Azusa the Ghost Bow", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card in Defense Position, but banish it when it leaves the field.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "defense" }) end }
end)

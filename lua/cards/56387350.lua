-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(56387350, "Vampire Baby", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon that monster to your side of the field.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)

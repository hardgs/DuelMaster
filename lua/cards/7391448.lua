-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(7391448, "Goyo Guardian", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon that monster to your field in Defense Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)

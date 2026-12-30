-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(55501446, "Lightserpent", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon it from the Graveyard.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)

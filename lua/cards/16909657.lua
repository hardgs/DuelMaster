-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(16909657, "Reptilianne Scylla", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon that monster from the Graveyard to your side of the field in face-up Defense Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)

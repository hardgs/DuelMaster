-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(80727721, "Jurrac Aeolo", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon that monster from the Graveyard.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)

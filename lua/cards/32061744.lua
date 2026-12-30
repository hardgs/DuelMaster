-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(32061744, "Wattkeeper", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon that monster from the Graveyard.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

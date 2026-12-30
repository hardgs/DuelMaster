-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(91557476, "Sunvine Thrasher", function(c)
  c:ignition{ range = { "monster" }, description = "Destroy this card.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon that monster to your zone a Link Monster points to, but negate its effects.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(74841885, "Sky Scourge Invicil", function(c)
  c:ignition{ range = { "monster" }, description = "Negate the effects of all Spell Cards.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "negate", destroy = false }) end }
end)

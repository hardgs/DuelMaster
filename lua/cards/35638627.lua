-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(35638627, "Worm Warlord", function(c)
  c:ignition{ range = { "monster" }, description = "Negate the effects of Effect Monsters destroyed by battle with this card.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

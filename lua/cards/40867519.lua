-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(40867519, "Silent Insect", function(c)
  c:ignition{ range = { "monster" }, description = "Negate the effects of all Continuous Spell Cards and Continuous Trap Cards.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

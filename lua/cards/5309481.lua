-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(5309481, "Revived King Ha Des", function(c)
  c:ignition{ range = { "monster" }, description = "Negate the effects of Effect Monsters destroyed by battle with Zombie-Type monsters you control.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

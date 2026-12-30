-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(88928798, "Guard Mines", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the effect and destroy that card.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(98956134, "Destruction Jammer", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Discard 1 card.", operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) kit.op(g, { op = "negate", destroy = false }) end }
end)

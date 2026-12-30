-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(7375867, "Dracotail Mululu", function(c)
  c:ignition{ range = { "monster" }, description = "you can negate the effects of 1 face-up monster your opponent controls.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

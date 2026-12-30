-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(57420265, "Fishborg Harpooner", function(c)
  c:ignition{ range = { "monster" }, description = "You can negate the effects of 1 Effect Monster your opponent controls, until the end of this turn.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

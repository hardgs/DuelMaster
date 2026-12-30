-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(81146288, "Rosaria, the Stately Fallen Angel", function(c)
  c:ignition{ range = { "monster" }, description = "You can negate the effects of all other face-up cards currently on the field, until the end of this turn.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

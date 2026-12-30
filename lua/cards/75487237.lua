-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(75487237, "Mid Shield Gardna", function(c)
  c:ignition{ range = { "monster" }, description = "Negate the activation of any Spell Card that targets this 1 face-down monster.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

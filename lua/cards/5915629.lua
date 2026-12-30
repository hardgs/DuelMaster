-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(5915629, "The Gift of Greed", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Your opponent draws 2 cards.", operation = function(g) kit.op(g, { op = "draw", n = 2, who = "opponent" }) end }
end)

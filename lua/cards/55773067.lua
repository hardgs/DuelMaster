-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(55773067, "Drop Off", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Your opponent discards 1 card they just drew.", operation = function(g) kit.op(g, { op = "discardRandom", n = 1, who = "opponent" }) end }
end)

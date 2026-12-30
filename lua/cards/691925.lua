-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(691925, "Solar Recharge", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "draw 2 cards", operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) kit.op(g, { op = "mill", n = 2, who = "me" }) end }
end)

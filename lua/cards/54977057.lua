-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(54977057, "Cards from the Sky", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "and if you do, draw 2 cards.", operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)

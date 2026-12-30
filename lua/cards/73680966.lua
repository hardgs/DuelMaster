-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(73680966, "The Beginning of the End", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "draw 3 cards.", operation = function(g) kit.op(g, { op = "draw", n = 3, who = "me" }) end }
end)

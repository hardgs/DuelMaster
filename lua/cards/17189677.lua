-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(17189677, "Snake Rain", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Discard 1 card.", operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)

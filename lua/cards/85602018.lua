-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(85602018, "Last Will", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "shuffle your Deck.", operation = function(g) kit.op(g, { op = "shuffle" }) end }
end)

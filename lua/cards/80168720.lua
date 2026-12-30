-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(80168720, "Darkness Approaches", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Discard 2 cards from your hand.", operation = function(g) kit.op(g, { op = "discard", n = 2, who = "me" }) end }
end)

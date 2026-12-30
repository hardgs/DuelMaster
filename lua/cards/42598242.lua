-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(42598242, "Special Hurricane", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Discard 1 card from your hand.", operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)

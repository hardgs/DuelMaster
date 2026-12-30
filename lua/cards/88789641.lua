-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(88789641, "Hallowed Life Barrier", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Discard 1 card from your hand.", operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(92595643, "Fine", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Discard 2 cards.", operation = function(g) kit.op(g, { op = "discard", n = 2, who = "me" }) end }
end)

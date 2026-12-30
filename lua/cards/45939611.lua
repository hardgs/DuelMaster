-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(45939611, "Little Fairy", function(c)
  c:ignition{ range = { "monster" }, description = "You can send 1 card from your hand to the Graveyard;", operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)

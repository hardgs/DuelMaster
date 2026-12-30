-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(43363035, "Wandering Titan of Tartarus", function(c)
  c:ignition{ range = { "monster" }, description = "You can send 1 card from your hand to the GY;", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)

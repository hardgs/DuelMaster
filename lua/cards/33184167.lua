-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(33184167, "Tribe-Infecting Virus", function(c)
  c:ignition{ range = { "monster" }, description = "Discard 1 card from your hand and declare 1 Type of monster.", operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)

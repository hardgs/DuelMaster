-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(56704140, "Geomancer of the Ice Barrier", function(c)
  c:ignition{ range = { "monster" }, description = "Discard 1 card and declare 1 Attribute.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)

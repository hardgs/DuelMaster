-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(27784944, "The Weather Painter Aurora", function(c)
  c:ignition{ range = { "banished" }, description = "You can Special Summon this banished card.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

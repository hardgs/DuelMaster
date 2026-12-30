-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(25824484, "Sylvan Hermitree", function(c)
  c:ignition{ range = { "monster" }, description = "send it to the Graveyard, and if you do, draw 1 card.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
end)

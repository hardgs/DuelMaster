-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(69303178, "Majestic Mech - Ohka", function(c)
  c:ignition{ range = { "monster" }, description = "Send it to the Graveyard.", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
end)

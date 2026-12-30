-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(80885324, "Search Striker", function(c)
  c:ignition{ range = { "monster" }, description = "you can destroy the monster immediately with this card's effect without flipping it face-up or applying damage calculation.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

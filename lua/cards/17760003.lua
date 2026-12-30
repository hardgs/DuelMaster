-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(17760003, "Genex Ally Triarm", function(c)
  c:ignition{ range = { "monster" }, description = "destroy it and draw 1 card.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

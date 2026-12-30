-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(94081496, "Shiny Black \"C\"", function(c)
  c:quick{ range = { "monster" }, description = "destroy that target.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

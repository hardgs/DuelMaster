-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(38742075, "Frontier Wiseman", function(c)
  c:ignition{ range = { "monster" }, description = "and if you do, destroy that card.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

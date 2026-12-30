-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(77102944, "Appliancer Laundry Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "You can banish that opponent's monster.", operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" } }) end }
  c:ignition{ range = { "monster" }, description = "You can destroy that opponent's monster", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

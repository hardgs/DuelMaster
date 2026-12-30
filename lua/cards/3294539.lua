-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(3294539, "Crimson Blade Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "You can destroy that monster.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

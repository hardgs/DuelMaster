-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(61132951, "Heroic Challenger - Night Watchman", function(c)
  c:ignition{ range = { "monster" }, description = "You can destroy that monster.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

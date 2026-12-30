-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(1580833, "Dinomist Stegosaur", function(c)
  c:ignition{ range = { "monster" }, description = "You can destroy those monsters.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

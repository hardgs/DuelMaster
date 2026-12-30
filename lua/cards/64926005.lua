-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(64926005, "Samurai of the Ice Barrier", function(c)
  c:ignition{ range = { "monster" }, description = "Destroy this card", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)

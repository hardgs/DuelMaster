-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(53828396, "Adhesive Explosive", function(c)
  c:ignition{ range = { "monster" }, description = "destroy the monster this card is equipped to.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

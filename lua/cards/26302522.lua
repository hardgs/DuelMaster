-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(26302522, "Blast Sphere", function(c)
  c:ignition{ range = { "monster" }, description = "Destroy the monster this card is equipped to", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

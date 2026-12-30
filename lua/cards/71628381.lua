-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(71628381, "Multiple Piece Golem", function(c)
  c:ignition{ range = { "monster" }, description = "you can return it to the Extra Deck.", operation = function(g) kit.op(g, { op = "toExtra", sel = { t = "target" } }) end }
  c:ignition{ range = { "monster" }, description = "you can Special Summon them.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(83711531, "Red-Eyes Metal Claws Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon this card from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

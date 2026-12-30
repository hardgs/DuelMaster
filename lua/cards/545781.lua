-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(545781, "Mahaama the Fairy Dragon", function(c)
  c:quick{ range = { "monster" }, description = "You can Special Summon this card from your hand, then apply 1 of these effects.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

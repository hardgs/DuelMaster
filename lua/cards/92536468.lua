-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(92536468, "D/D/D Rebel King Leonidas", function(c)
  c:ignition{ range = { "spell" }, description = "You can destroy this card, and if you do, any effect that would inflict damage to a player this turn increases their LP by the same amount, instead.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card from your hand", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

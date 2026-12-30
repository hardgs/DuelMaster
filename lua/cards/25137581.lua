-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(25137581, "Sneaky \"C\"", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card from your hand in face-down Defense Position, and if you do, during the End Phase of this turn", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

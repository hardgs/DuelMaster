-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(89974735, "Burgundy the Magic Elf", function(c)
  c:ignition{ range = { "monster" }, description = "You can inflict 400 damage to your opponent for each card discarded.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "damage", n = 400, who = "opponent" }) end }
end)

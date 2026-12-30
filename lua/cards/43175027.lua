-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(43175027, "Glacial Beast Blizzard Wolf", function(c)
  c:ignition{ range = { "monster" }, description = "You can negate the attack, and if you do, Special Summon 1 Level 4 or lower WATER monster from your hand, except \"Glacial Beast Blizzard Wolf\".", operation = function(g) kit.op(g, { op = "negateAttack" }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card in Attack Position, but banish it when it leaves the field.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

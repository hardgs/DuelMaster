-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(84121193, "Codebreaker Virus Swordsman", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Codebreaker Zero Day\" from your hand, Deck, or GY, to any zone a Link Monster points to.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "codebreaker zero day" }, isLink = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card, but banish it when it leaves the field.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

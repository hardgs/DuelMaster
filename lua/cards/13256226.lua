-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(13256226, "Elemental HERO Spirit of Neos", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card from your hand in Defense Position, and if you do, it cannot be destroyed by battle.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "defense" }) end }
  c:ignition{ range = { "monster" }, description = "You can shuffle this card into the Deck, and if you do, Special Summon 1 \"Elemental HERO\" Normal Monster from your Deck.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "self" }, pos = "shuffle" }) end }
end)

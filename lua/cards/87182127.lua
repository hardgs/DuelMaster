-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(87182127, "Ancient Gear Howitzer", function(c)
  c:ignition{ range = { "monster" }, description = "You can inflict 1000 damage to your opponent.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, operation = function(g) kit.op(g, { op = "damage", n = 1000, who = "opponent" }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Ancient Gear\" monster from your Deck, ignoring its Summoning conditions.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "ancient gear" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

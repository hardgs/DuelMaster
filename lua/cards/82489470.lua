-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(82489470, "The Golden Swordsoul", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card from your hand", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) kit.op(g, { op = "negateAttack" }) end }
  c:trigger{ range = { "banished" }, description = "Special Summon 1 LIGHT Spellcaster monster from your hand or GY whose ATK equals its own DEF.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "banished" }) end, event = "banished", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Spellcaster", attribute = "LIGHT" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

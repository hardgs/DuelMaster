-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(52467217, "Gozuki", function(c)
  c:trigger{ range = { "grave" }, description = "Special Summon 1 Zombie monster from your hand.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "sent_to_grave" } }) end, event = "sent_to_grave", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Zombie" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(58012707, "Giant Ballpark", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can Special Summon 1 Insect Normal Monster from your GY.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "event", event = "sent_to_grave", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", race = "Insect", isNormal = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

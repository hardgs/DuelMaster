-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(12801833, "Traptrip Garden", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon 1 \"Traptrix\" monster from your hand or GY.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "traptrix" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

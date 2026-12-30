-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(45115956, "Ancient Warriors Saga - Deception and Betrayal", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Ancient Warriors\" monster from your hand", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "ancient warriors" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(74997493, "Saryuja Skull Dread", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 monster from your hand.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can draw 4 cards", operation = function(g) kit.op(g, { op = "draw", n = 4, who = "me" }) kit.op(g, { op = "toDeck", sel = { t = "cards", who = "me", where = "hand", filter = { kind = "any" }, n = { min = 3, max = 3 } }, pos = "bottom" }) end }
end)

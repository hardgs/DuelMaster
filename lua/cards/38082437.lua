-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(38082437, "Morphtronic Telefon", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon 1 \"Morphtronic\" monster from your GY with a Level equal to or lower than the result.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "morphtronic" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

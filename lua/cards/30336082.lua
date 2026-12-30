-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(30336082, "Sangen Summoning", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Tenpai Dragon\" monster from your Deck to your hand", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "tenpai dragon" } }, n = { min = 1, max = 1 } }, reveal = true }) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)

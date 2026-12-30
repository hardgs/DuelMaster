-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(38339996, "Rescue-ACE Impulse", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "Special Summon 1 Machine \"Rescue-ACE\" monster from your Deck.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "monster" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Machine", names = { "rescue-ace" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

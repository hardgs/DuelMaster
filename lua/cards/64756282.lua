-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(64756282, "Witchcrafter Genni", function(c)
  c:quick{ range = { "monster" }, description = "Special Summon 1 \"Witchcrafter\" monster from your Deck, except \"Witchcrafter Genni\".", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "witchcrafter" }, exclude = "witchcrafter genni" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

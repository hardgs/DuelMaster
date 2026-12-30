-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(7805147, "Soldier Dragons", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can Special Summon 1 Level 2 or lower Dragon monster from your Deck.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Dragon", levelMax = 2 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

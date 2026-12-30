-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(5641251, "F.A. Dead Heat", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "You can Special Summon 1 \"F.A.\" monster from your Deck.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "attack", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "f.a." } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

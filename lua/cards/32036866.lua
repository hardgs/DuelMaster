-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(32036866, "F.A. Overheat", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 \"F.A.\" monster from your hand, and if you do, increase its Level by 3 until the end of this turn.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "f.a." } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

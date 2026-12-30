-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(44273680, "Star Seraph Sage", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon 1 \"Star Seraph\" monster from your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "star seraph" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

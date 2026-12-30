-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(72772445, "Triamid Kingolem", function(c)
  c:continuous{ stat = { atk = 500, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "monster", race = "Rock" } } }) end, description = "All Rock-Type monsters on the field gain 500 ATK." }
  c:activate{ range = { "hand" }, description = "You can Special Summon 1 \"Triamid\" monster from your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "triamid" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

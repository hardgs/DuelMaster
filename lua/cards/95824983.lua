-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(95824983, "Electric Jellyfish", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon 1 WATER monster from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", attribute = "WATER" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:quick{ range = { "monster" }, speed = 2, description = "You can negate that effect, then", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "spell" }) end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "negated_effects", dur = "end_turn" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(70522875, "Dragunity Lord - Georgius", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 5 or higher \"Dragunity\" monster from your Extra Deck or GY.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "dragunity" }, levelMin = 5 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:quick{ range = { "monster" }, speed = 2, description = "negate that effect.", condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "spell" }) end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "negated_effects", dur = "end_turn" }) end }
end)

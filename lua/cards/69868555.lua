-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(69868555, "Ruins of the Divine Dragon Lords", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon 1 \"Dragon Lord Token\" (Dragon/LIGHT/Level 1/ATK 0/DEF 0).", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "both", where = "deck", filter = { where = "field", who = "both", kind = "monster", attribute = "LIGHT", names = { "dragon lord token" }, level = 1, atk = 0, isToken = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:activate{ range = { "hand" }, description = "add this card to your hand.", condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "grave" }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)

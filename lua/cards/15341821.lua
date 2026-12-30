-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(15341821, "Dandylion", function(c)
  c:trigger{ range = { "grave" }, description = "Special Summon 2 \"Fluff Tokens\" (Plant-Type/WIND/Level 1/ATK 0/DEF 0) in Defense Position.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "sent_to_grave" } }) end, mandatory = true, event = "sent_to_grave", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "both", where = "deck", filter = { where = "field", who = "both", kind = "monster", pos = "defense", attribute = "WIND", names = { "fluff tokens" }, level = 1, atk = 0, isToken = true }, n = { min = 2, max = 2 } }, pos = "attack" }) end }
end)

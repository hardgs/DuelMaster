-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(14089428, "Blue Thunder T-45", function(c)
  c:trigger{ range = { "grave" }, description = "Special Summon 1 \"Thunder Option Token\" (Machine-Type/LIGHT/Level 4/ATK 1500/DEF 1500).", condition = function(g) return kit.self_ok(g, "by") and kit.check_cond(g, { t = "event", event = "battle_destroyed" }) end, mandatory = true, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "both", where = "deck", filter = { where = "field", who = "both", kind = "monster", attribute = "LIGHT", names = { "thunder option token" }, level = 4, atk = 1500, isToken = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

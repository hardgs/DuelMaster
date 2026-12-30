-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(50838440, "Three in One", function(c)
  c:trigger{ description = "Special Summon 3 Normal Monsters from your GY.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "opponent" }) and kit.check_cond(g, { t = "phase", phase = "end", who = "opponent" }) end, mandatory = true, event = "phase_start", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", isNormal = true }, n = { min = 3, max = 3 } }, pos = "attack" }) end }
end)

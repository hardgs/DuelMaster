-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(85150300, "Spirit Poacher", function(c)
  c:trigger{ description = "Special Summon 1 Level 4 or lower monster from your Deck.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "opponent" }) and kit.check_cond(g, { t = "phase", phase = "standby", who = "opponent" }) end, event = "phase_start", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

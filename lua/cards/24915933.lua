-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(24915933, "Granguignol the Dusk Dragon", function(c)
  c:trigger{ range = { "monster" }, description = "Special Summon 1 \"Dogmatika\" monster from your Deck or 1 \"Despia\" monster from your Extra Deck.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "special_summoned", who = "opponent" }) end, event = "special_summoned", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "dogmatika" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

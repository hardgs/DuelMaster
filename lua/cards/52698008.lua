-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(52698008, "Cyberse Wicckid", function(c)
  c:trigger{ range = { "monster" }, description = "add 1 Cyberse Tuner from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, event = "special_summoned", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Cyberse", typeInc = "Tuner", exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

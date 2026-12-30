-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(72498838, "Rilliona, the Magistus of Verre", function(c)
  c:trigger{ range = { "monster" }, description = "Add 1 \"Magistus\" Spell/Trap from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "normal_summoned", "special_summoned" } }) end, event = { "normal_summoned", "special_summoned" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "magistus" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

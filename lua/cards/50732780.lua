-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(50732780, "Stygian Security", function(c)
  c:trigger{ range = { "grave" }, description = "Special Summon 1 Level 1 Fiend-Type monster from your Deck.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "battle_destroyed" }, reason = "battle" }) end, mandatory = true, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Fiend", level = 1 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

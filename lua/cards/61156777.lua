-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(61156777, "BOXer", function(c)
  c:trigger{ range = { "grave" }, description = "Special Summon 1 EARTH monster from your Deck.", condition = function(g) return kit.self_ok(g, "by") and kit.check_cond(g, { t = "event", event = "battle_destroyed" }) end, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", attribute = "EARTH" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

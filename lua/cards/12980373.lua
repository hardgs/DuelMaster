-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(12980373, "Madolche Mewfeuille", function(c)
  c:trigger{ range = { "grave" }, description = "Shuffle this card into your Deck.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "destroyed", "battle_destroyed" } }) end, mandatory = true, event = { "destroyed", "battle_destroyed" }, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "self" }, pos = "shuffle" }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Madolche\" monster from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "madolche" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(52404456, "Madolche Messengelato", function(c)
  c:trigger{ range = { "grave" }, description = "Shuffle this card into the Deck.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "destroyed", "battle_destroyed" } }) end, mandatory = true, event = { "destroyed", "battle_destroyed" }, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "self" }, pos = "shuffle" }) end }
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Madolche\" Spell/Trap Card from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "madolche" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

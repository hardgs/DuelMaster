-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(8662794, "Codebreaker Zero Day", function(c)
  c:trigger{ range = { "grave" }, description = "Destroy this card.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "battle_destroyed" } }) end, mandatory = true, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Codebreaker Zero Day\" from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "codebreaker zero day" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

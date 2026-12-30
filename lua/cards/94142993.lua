-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(94142993, "Tindangle Intruder", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Tindangle\" card from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "tindangle" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:trigger{ range = { "monster" }, description = "Special Summon this card in face-down Defense Position (this is not optional).", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, mandatory = true, event = "special_summoned", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

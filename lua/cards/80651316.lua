-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(80651316, "Evolsaur Cerato", function(c)
  c:trigger{ range = { "monster" }, description = "It gains 200 ATK.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, mandatory = true, event = "special_summoned", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 200, def = 0, dur = "permanent" }) end }
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Evoltile\" monster from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "evoltile" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

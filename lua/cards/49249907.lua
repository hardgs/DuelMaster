-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(49249907, "Yosenju Magat", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Yosenju\" monster from your Deck, except \"Yosenju Magat\".", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "yosenju" }, exclude = "yosenju magat" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:trigger{ range = { "monster" }, description = "Return it to the hand.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "end", who = "me" }) end, mandatory = true, event = "phase_start", operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)

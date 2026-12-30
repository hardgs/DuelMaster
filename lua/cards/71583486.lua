-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(71583486, "Outstanding Dog Mary", function(c)
  c:trigger{ range = { "grave" }, description = "Add 1 \"Outstanding Dog Marron\" from your Deck to your hand", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "sent_to_grave" } }) end, event = "sent_to_grave", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "outstanding dog marron" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

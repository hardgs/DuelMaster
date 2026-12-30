-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(90299015, "Vampire Ghost", function(c)
  c:trigger{ range = { "monster" }, description = "add 1 Level 4 or higher \"Vampire\" monster from your Deck to your hand", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "normal_summoned" } }) end, event = "normal_summoned", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "vampire" }, levelMin = 4, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

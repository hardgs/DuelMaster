-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(24088928, "Skull Archfiend of Chaos", function(c)
  c:trigger{ range = { "grave" }, description = "add 1 Ritual Monster whose name is mentioned on that card from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "sent_to_grave" } }) end, event = "sent_to_grave", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", isRitual = true, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

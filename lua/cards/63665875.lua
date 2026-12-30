-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(63665875, "Goblin Zombie", function(c)
  c:trigger{ range = { "grave" }, description = "Add 1 Zombie monster with 1200 or less DEF from your Deck to your hand.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "sent_to_grave" } }) end, mandatory = true, event = "sent_to_grave", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Zombie", exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

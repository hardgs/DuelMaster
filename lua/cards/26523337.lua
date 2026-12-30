-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(26523337, "Psiics, Moonlight of the Ghoti", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 Fish monster from your Deck to your hand, except \"Psiics, Moonlight of the Ghoti\"", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Fish", names = { "psiics, moonlight of the ghoti" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:trigger{ range = { "banished" }, description = "Special Summon this card.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "banished" } }) end, event = "banished", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

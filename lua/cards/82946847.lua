-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(82946847, "Petiteranodon", function(c)
  c:trigger{ range = { "grave" }, description = "Special Summon 1 Level 4 or higher Dinosaur-Type monster from your Deck, but it cannot attack this turn.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "destroyed" }, reason = "effect" }) end, mandatory = true, event = "destroyed", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Dinosaur", levelMin = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

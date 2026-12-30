-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(51043243, "Worm Cartaros", function(c)
  c:trigger{ range = { "monster" }, description = "Add 1 Level 4 or lower Reptile-Type \"Worm\" monster from your Deck to your hand.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "flipped", "flip_summoned" } }) end, event = { "flipped", "flip_summoned" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Reptile", names = { "worm" }, levelMax = 4, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

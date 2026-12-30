-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(28118128, "Baby Raccoon Tantan", function(c)
  c:trigger{ range = { "monster" }, description = "Special Summon 1 Level 2 Beast-Type monster from your Deck, except \"Baby Raccoon Tantan\".", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "flipped", "flip_summoned" } }) end, event = { "flipped", "flip_summoned" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Beast", names = { "baby raccoon tantan" }, exclude = "baby raccoon tantan", level = 2 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(88686573, "Nimble Angler", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon up to 2 Level 3 or lower \"Nimble\" monsters from your Deck, except \"Nimble Angler\".", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "nimble" }, exclude = "nimble angler", levelMax = 3 }, n = { min = 0, max = 2 } }, pos = "attack" }) end }
end)

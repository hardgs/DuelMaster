-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(68353324, "Nimble Beaver", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 3 or lower \"Nimble\" monster from your Deck or GY.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "nimble" }, levelMax = 3 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

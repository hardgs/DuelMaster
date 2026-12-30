-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(31548814, "Void Feast", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon up to 3 \"Infernoid\" monsters from your Deck, whose total Levels exactly equal 8, ignoring their Summoning conditions.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "infernoid" } }, n = { min = 0, max = 3 } }, pos = "attack" }) end }
end)

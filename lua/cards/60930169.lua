-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(60930169, "Broken Blocker", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon up to 2 monsters with the same name as that monster from your Deck in face-up Defense Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", faceUp = true, pos = "defense" }, n = { min = 0, max = 2 } }, pos = "attack" }) end }
end)

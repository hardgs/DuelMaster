-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(10118318, "Reinforce Truth", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 Level 2 or lower Warrior-Type monster from your Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Warrior", levelMax = 2 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(96965364, "Insect Imitation", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 Insect-Type monster from your Deck whose Level is 1 higher than the Tributed monster's.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Insect" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(66701162, "Nightmare Twinkle", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 7 or lower Illusion monster from your Deck, except \"Nightmare Twinkle\", but return it to the hand during the End Phase.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Illusion", names = { "nightmare twinkle" }, exclude = "nightmare twinkle", levelMax = 7 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

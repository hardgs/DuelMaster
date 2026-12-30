-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(85138716, "Rescue Rabbit", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon 2 Level 4 or lower Normal Monsters with the same name from your Deck, but destroy them during the End Phase.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", levelMax = 4, isNormal = true }, n = { min = 2, max = 2 } }, pos = "attack" }) end }
end)

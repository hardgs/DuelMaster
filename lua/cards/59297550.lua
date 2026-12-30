-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(59297550, "Wind-Up Magician", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 4 or lower \"Wind-Up\" monster from your Deck in face-up Defense Position.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", faceUp = true, pos = "defense", attribute = "WIND", names = { "wind-up" }, levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

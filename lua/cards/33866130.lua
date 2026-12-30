-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(33866130, "Naturia Cliff", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon 1 Level 4 or lower \"Naturia\" monster from your Deck in face-up Attack Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", faceUp = true, pos = "attack", names = { "naturia" }, levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(24103628, "Phantom Magician", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"HERO\" monster with 1000 or less ATK from your Deck in face-up Defense Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", faceUp = true, pos = "defense", names = { "hero" }, atkMax = 1000 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(7602840, "UFOroid", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon 1 Machine-Type monster with 1500 or less ATK from your Deck in face-up Attack Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", faceUp = true, pos = "attack", race = "Machine", atkMax = 1500 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

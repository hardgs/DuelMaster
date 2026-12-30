-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(46382143, "Numeron Creation", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 \"Number\" Dragon Xyz Monster from your Extra Deck, then attach this card on the field to it as material.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", race = "Dragon", names = { "number" }, isXyz = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

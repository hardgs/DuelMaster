-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(23297235, "Flamvell Firedog", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 FIRE monster with 200 or less DEF from your Deck, except \"Flamvell Firedog\".", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", attribute = "FIRE", names = { "flamvell firedog" }, exclude = "flamvell firedog" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

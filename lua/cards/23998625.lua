-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(23998625, "Number 53: Heart-eartH", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Number 92: Heart-eartH Dragon\" from your Extra Deck and attach this card from the Graveyard to it as an Xyz Material.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", attribute = "EARTH", names = { "number 92: heart-earth dragon" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

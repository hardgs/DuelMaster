-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(70980824, "Trishula, Zero Dragon of the Ice Barrier", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Trishula, Dragon of the Ice Barrier\" from your Extra Deck or GY, its ATK becomes 3300", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", race = "Dragon", names = { "trishula, dragon of the ice barrier" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(81519836, "Vernusylph of the Misting Seedlings", function(c)
  c:ignition{ range = { "monster" }, description = "also add 1 EARTH Fairy monster from your Deck to your hand, except \"Vernusylph of the Misting Seedlings\", then you can Special Summon 1 EARTH monster from your GY.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Fairy", attribute = "EARTH", names = { "vernusylph of the misting seedlings" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

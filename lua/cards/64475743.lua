-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(64475743, "Kittytail, Mystical Beast of the Forest", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 Beast, Beast-Warrior, Winged Beast, Insect, or Plant monster from your Deck to your hand, except \"Kittytail, Mystical Beast of the Forest\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Plant", names = { "kittytail, mystical beast of the forest" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

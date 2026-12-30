-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(13903402, "Mardel, Generaider Boss of Light", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Generaider\" card or 1 Plant monster from your Deck to your hand, except \"Mardel, Generaider Boss of Light\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Plant", attribute = "LIGHT", names = { "generaider" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(51618973, "Avance, Swordsman of the Nekroz", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Nekroz\" monster from your Deck, except \"Avance, Swordsman of the Nekroz\".", limit = { count = 1, per = "duel", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "nekroz" }, exclude = "avance, swordsman of the nekroz" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

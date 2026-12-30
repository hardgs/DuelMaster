-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(92919429, "Diviner of the Herald", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 2 or lower Fairy monster from your hand or Deck, except \"Diviner of the Herald\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Fairy", names = { "diviner of the herald" }, exclude = "diviner of the herald", levelMax = 2 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

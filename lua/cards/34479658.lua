-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(34479658, "Dark Alligator", function(c)
  c:ignition{ range = { "hand" }, description = "You can Tribute Summon this card by Tributing 1 Reptile monster.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can add 1 Reptile monster from your Deck to your hand, except \"Dark Alligator\".", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Reptile", attribute = "DARK", names = { "dark alligator" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

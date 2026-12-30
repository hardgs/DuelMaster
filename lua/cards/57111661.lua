-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(57111661, "Maliss <C> TB-11", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 \"Maliss\" monster from your Deck, or if your opponent controls 3 or more cards", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "maliss" } }, n = { min = 3, max = 99, minOnly = true } }, pos = "attack" }) end }
  c:activate{ description = "you can Special Summon 1 \"Maliss\" Link Monster from your Extra Deck instead.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "maliss" }, isLink = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(46659709, "Galaxy Soldier", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon this card from your hand in Defense Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "defense" }) end }
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Galaxy\" monster from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "galaxy" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

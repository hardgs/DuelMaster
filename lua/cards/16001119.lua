-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(16001119, "Red Potan", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Potan\" monster from your hand or Deck.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", names = { "potan" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "potan" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

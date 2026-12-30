-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(18236002, "Prank-Kids Lampsies", function(c)
  c:ignition{ range = { "monster" }, description = "You can inflict 500 damage to your opponent", operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
  c:ignition{ range = { "monster" }, description = "you can Special Summon 1 \"Prank-Kids\" monster from your hand or Deck in Defense Position, except \"Prank-Kids Lampsies\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", pos = "defense", names = { "prank-kids" }, exclude = "prank-kids lampsies" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

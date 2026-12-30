-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(71278040, "Parallel eXceed", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card from your hand to your zone that Link Monster points to.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Parallel eXceed\" from your Deck.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "parallel exceed" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

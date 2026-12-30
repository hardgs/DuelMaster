-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(99937011, "Mudora the Sword Oracle", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon this card from your hand", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:quick{ range = { "monster" }, speed = 2, description = "shuffle them into the Deck.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 0, max = 3 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "exchange of the spirit" } } }) end, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) end }
end)

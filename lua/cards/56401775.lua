-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(56401775, "Melffy Pony", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can return this card to the hand", condition = function(g) return kit.check_cond(g, { t = "chain" }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
  c:ignition{ range = { "monster" }, description = "you can add 1 Level 2 or lower Beast monster from your GY to your hand, except \"Melffy Pony\".", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", race = "Beast", names = { "melffy pony" }, exclude = "gy", levelMax = 2 }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card from your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

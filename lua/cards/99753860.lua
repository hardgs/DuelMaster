-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(99753860, "Ars Magna the Division and the Union", function(c)
  c:ignition{ range = { "monster" }, description = "You can banish this card from your hand;", cost = function(g) if kit.pay(g, { op = "banishSelf", from = "hand" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "ars magna" }, isLink = true }, n = { min = 0, max = 3 } }, pos = "attack" }) end }
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)

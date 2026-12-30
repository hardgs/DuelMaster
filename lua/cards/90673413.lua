-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(90673413, "Gagagarevenge", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon it and equip it with this card.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "gagaga" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
  c:trigger{ range = { "spell" }, description = "destroy the equipped monster.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "left_field" } }) end, mandatory = true, event = "left_field", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "equipped" } }) end }
end)

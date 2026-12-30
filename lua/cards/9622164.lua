-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(9622164, "D.D.R. - Different Dimension Reincarnation", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Discard 1 card", operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
  c:activate{ range = { "hand" }, description = "Special Summon it in Attack Position, and equip it with this card.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { where = "banished", who = "me", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
  c:trigger{ range = { "spell" }, description = "destroy the equipped monster.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "left_field" } }) end, mandatory = true, event = "left_field", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "equipped" } }) end }
end)

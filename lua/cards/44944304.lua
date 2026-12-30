-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(44944304, "Performapal Laugh Maker", function(c)
  c:ignition{ range = { "spell" }, description = "You can gain 1000 LP.", operation = function(g) kit.op(g, { op = "heal", n = 1000, who = "me" }) end }
  c:trigger{ range = { "grave" }, description = "Special Summon it.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "battle_destroyed" } }) end, event = "battle_destroyed", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(97836203, "T.G. Halberd Cannon", function(c)
  c:quick{ range = { "monster" }, description = "You can negate the Summon", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "event" }, approx = true }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:trigger{ range = { "grave" }, description = "Special Summon that target.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "sent_to_grave" } }) end, event = "sent_to_grave", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "t.g." } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)

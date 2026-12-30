-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(85374678, "Super Quantum Green Layer", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Super Quant\" monster from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "super quant" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:trigger{ range = { "grave" }, description = "draw 1 card.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "sent_to_grave" } }) end, event = "sent_to_grave", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(99668578, "Satellarknight Procyon", function(c)
  c:trigger{ range = { "monster" }, description = "and if you do, draw 1 card.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "summoned" } }) end, event = "summoned", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)

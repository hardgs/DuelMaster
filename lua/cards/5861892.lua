-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(5861892, "Arcana Force EX - The Light Ruler", function(c)
  c:trigger{ range = { "grave" }, description = "add that target to your hand.", condition = function(g) return kit.self_ok(g, "by") and kit.check_cond(g, { t = "event", event = "battle_destroyed" }) end, event = "battle_destroyed", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
  c:quick{ range = { "monster" }, description = "and if you do, destroy it.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

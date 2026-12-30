-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(78275321, "Fire Ant Ascator", function(c)
  c:trigger{ range = { "grave" }, description = "Special Summon that target, but its effects are negated", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "battle_destroyed" }, reason = "battle" }) end, event = "battle_destroyed", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", level = 5 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
end)

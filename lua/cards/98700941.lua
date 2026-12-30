-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(98700941, "Trickstar Lilybell", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon it from your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
  c:continuous{ props = { "direct_attack" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card can attack directly." }
  c:trigger{ range = { "monster" }, description = "add it to your hand.", condition = function(g) return kit.self_ok(g, "by") and kit.check_cond(g, { t = "event", event = "damage_dealt", reason = "battle", who = "opponent" }) end, event = "damage_dealt", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "trickstar" } } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)

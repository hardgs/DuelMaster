-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(31102447, "Amazoness Spy", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon this card from your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:trigger{ range = { "grave" }, description = "return it to the hand, or shuffle it into the Deck.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "battle_destroyed" }, reason = "battle" }) end, event = "battle_destroyed", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "amazoness" }, exclude = "amazoness spy" } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)

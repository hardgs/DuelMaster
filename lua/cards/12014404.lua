-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(12014404, "Gagaga Cowboy", function(c)
  c:trigger{ range = { "monster" }, description = "Inflict 800 damage to your opponent.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "attack_declared" }) end, mandatory = true, event = "attack_declared", operation = function(g) kit.op(g, { op = "damage", n = 800, who = "opponent" }) end }
end)

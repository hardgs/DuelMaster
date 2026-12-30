-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(32448765, "Trickstar Holly Angel", function(c)
  c:trigger{ range = { "monster" }, description = "inflict 200 damage to your opponent.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "normal_summoned", "special_summoned" } }) end, mandatory = true, event = { "normal_summoned", "special_summoned" }, operation = function(g) kit.op(g, { op = "damage", n = 200, who = "opponent" }) end }
end)

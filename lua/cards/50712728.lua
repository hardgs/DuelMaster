-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(50712728, "Gravekeeper's Curse", function(c)
  c:trigger{ range = { "monster" }, description = "Inflict 500 damage to your opponent.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "summoned" } }) end, mandatory = true, event = "summoned", operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
end)

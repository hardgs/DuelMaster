-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(2407234, "Number 69: Heraldry Crest", function(c)
  c:trigger{ range = { "monster" }, description = "Negate the effects of all other face-up Xyz Monsters currently on the field.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, mandatory = true, event = "special_summoned", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

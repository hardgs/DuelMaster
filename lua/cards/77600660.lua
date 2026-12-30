-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(77600660, "Psychic Emperor", function(c)
  c:trigger{ range = { "monster" }, description = "gain 500 Life Points for each Psychic-Type monster in your Graveyard.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "normal_summoned", "special_summoned" } }) end, mandatory = true, event = { "normal_summoned", "special_summoned" }, operation = function(g) kit.op(g, { op = "heal", n = 500, who = "me" }) end }
end)

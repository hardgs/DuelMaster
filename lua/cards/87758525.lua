-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(87758525, "Favorite HERO Shining Flare Wingman", function(c)
  c:trigger{ range = { "monster" }, description = "draw 2 cards, and if you do, this card gains 1000 ATK.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, event = "special_summoned", operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)

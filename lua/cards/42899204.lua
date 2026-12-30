-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(42899204, "Evil Eye Mesmerism", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "destroy this card.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "and", c = { { t = "event", event = "special_summoned", who = "opponent" }, { t = "event", event = "left_field" } } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)

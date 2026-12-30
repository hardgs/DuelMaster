-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(7394770, "Brilliant Fusion", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "destroy that monster.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "and", c = { { t = "chain" }, { t = "event", event = { "left_field" } } } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(23213239, "Danger! Disturbance! Disorder!", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can destroy that opponent's monster.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "event", event = "destroyed", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", who = "me", kind = "monster", names = { "danger!" }, exclude = "danger!" }, n = { min = 1, max = 99, all = true } } }) end }
end)

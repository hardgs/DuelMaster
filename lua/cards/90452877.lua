-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(90452877, "Kozmojo", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "destroy it", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", names = { "kozmo" } } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "grave", filter = { where = "grave", who = "opponent", kind = "monster" }, n = { min = 1, max = 1 } } }) end }
end)

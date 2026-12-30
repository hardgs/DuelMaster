-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(2196767, "Gambler of Legend", function(c)
  c:ignition{ range = { "monster" }, description = "Destroy all monsters your opponent controls.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { where = "field", who = "opponent", kind = "monster" }, n = { min = 1, max = 99, all = true } } }) kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "field", filter = { where = "field", who = "me", kind = "any" }, n = { min = 1, max = 1 } } }) end }
end)

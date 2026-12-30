-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(3146695, "Psychic Reactor", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "also banish that opponent's monster.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", race = "Psychic" }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" } }) end }
end)

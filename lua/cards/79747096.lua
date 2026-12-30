-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(79747096, "Number C1: Numeron Chaos Gate Sunya", function(c)
  c:ignition{ range = { "monster" }, description = "Banish all monsters on the field.", operation = function(g) kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "monster", filter = { where = "field", who = "both", kind = "monster" }, n = { min = 1, max = 99, all = true } } }) end }
end)

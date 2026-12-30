-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(73879377, "Armed Dragon LV7", function(c)
  c:ignition{ range = { "monster" }, description = "destroy all monsters your opponent controls with ATK less than or equal to that sent monster's ATK.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { where = "field", who = "opponent", kind = "monster" }, n = { min = 1, max = 99, all = true } } }) end }
end)

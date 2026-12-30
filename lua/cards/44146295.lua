-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(44146295, "Mirrorjade the Iceblade Dragon", function(c)
  c:quick{ range = { "monster" }, description = "banish 1 monster on the field, also this card cannot use this effect next turn.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "monster", filter = { where = "field", who = "both", kind = "monster" }, n = { min = 1, max = 1 } } }) end }
  c:ignition{ range = { "monster" }, description = "You can destroy all monsters your opponent controls during the End Phase of this turn.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { where = "field", who = "opponent", kind = "monster" }, n = { min = 1, max = 99, all = true } } }) end }
end)

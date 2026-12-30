-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(58672736, "Dinowrestler Giga Spinosavate", function(c)
  c:ignition{ range = { "monster" }, description = "Your opponent's monsters cannot target monsters for attacks, except this one.", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, prop = "cannot_attack", dur = "end_turn" }) end }
  c:ignition{ range = { "monster" }, description = "destroy it.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

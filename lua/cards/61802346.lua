-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(61802346, "Blizzard Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "it cannot change its battle position or declare an attack until the end of your opponent's next turn.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "cannot_change_position", dur = "end_turn" }) end }
end)

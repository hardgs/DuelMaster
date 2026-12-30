-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(94770493, "Double or Nothing!", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "it can make a second attack during this Battle Phase, and if it does, its ATK is doubled during the Damage Step only.", condition = function(g) return kit.check_cond(g, { t = "event", event = "destroyed" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "attack_twice", dur = "end_turn" }) end }
end)

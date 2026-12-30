-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(17775525, "Superheavy Samurai Steam Train King", function(c)
  c:continuous{ props = { "attack_in_defense" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card can attack while in face-up Defense Position." }
  c:ignition{ range = { "monster" }, description = "destroy them.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "any" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:ignition{ range = { "monster" }, description = "and if you do, inflict 200 damage to your opponent for each card banished.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "damage", n = 200, who = "opponent" }) end }
end)

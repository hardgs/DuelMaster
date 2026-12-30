-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(15308295, "Abyss Actor - Comic Relief", function(c)
  c:ignition{ range = { "spell" }, description = "destroy this card.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", names = { "abyss actor" }, typeInc = "Pendulum" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
  c:continuous{ props = { "no_battle_damage" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "You take no battle damage from attacks involving this card." }
end)

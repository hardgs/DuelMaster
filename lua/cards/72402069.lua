-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(72402069, "D/D/D Super Doom King Bright Armageddon", function(c)
  c:ignition{ range = { "spell" }, description = "and if you do, inflict 1000 damage to your opponent for each monster destroyed.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", names = { "d/d/d" }, isSynchro = true } }) end, operation = function(g) kit.op(g, { op = "damage", n = 1000, who = "opponent" }) end }
  c:ignition{ range = { "monster" }, description = "You can place this card in your Pendulum Zone.", operation = function(g) kit.op(g, { op = "pendulumSet", sel = { t = "self" } }) end }
end)

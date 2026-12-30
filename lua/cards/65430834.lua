-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(65430834, "Jurassic Impact", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "and if you do, take 1000 damage for each monster destroyed, then inflict damage to your opponent, equal to the damage you took.", condition = function(g) return kit.check_cond(g, { t = "control", who = "opponent", filter = { where = "field", who = "me", kind = "monster", race = "Dinosaur" }, n = { min = 2, max = 99, minOnly = true } }) end, operation = function(g) kit.op(g, { op = "damage", n = 1000, who = "me" }) end }
end)

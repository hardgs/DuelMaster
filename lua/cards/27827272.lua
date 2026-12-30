-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(27827272, "Makiu, the Magical Mist", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "destroy all monsters your opponent controls with DEF less than or equal to the ATK of that monster.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", race = "Thunder", names = { "summoned skull" } } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { where = "field", who = "opponent", kind = "monster" }, n = { min = 1, max = 99, all = true } } }) end }
end)

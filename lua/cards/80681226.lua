-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(80681226, "Psychic Wave", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "inflict 600 damage to your opponent.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", race = "Machine" }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "damage", n = 600, who = "opponent" }) end }
end)

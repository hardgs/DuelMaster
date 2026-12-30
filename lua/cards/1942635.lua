-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(1942635, "Generaider Boss Loot", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Your opponent draws 1 card.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "and", c = { { t = "control", who = "opponent", filter = { where = "field", who = "opponent", kind = "monster", names = { "generaider" }, isEffect = true, isToken = true }, n = { min = 1, max = 1 } }, { t = "event", event = "destroyed" } } }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "opponent" }) end }
end)

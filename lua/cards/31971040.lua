-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(31971040, "Vaalmonica Chosen Melody", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Gain 500 LP, also for the rest of this turn", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", names = { "vaalmonica" }, isLink = true }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "heal", n = 500, who = "me" }) kit.op(g, { op = "damage", n = 500, who = "me" }) end }
  c:activate{ description = "you can negate the effects of 1 Effect Monster your opponent controls, until the end of this turn.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)

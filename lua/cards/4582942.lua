-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(4582942, "Vaalmonica Followed Rhythm", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Gain 500 LP", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", names = { "vaalmonica" }, isLink = true }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "heal", n = 500, who = "me" }) end }
  c:activate{ description = "you can destroy 1 Spell/Trap on the field.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "spelltrap", filter = { where = "spelltrap", who = "both", kind = "spelltrap" }, n = { min = 1, max = 1 } } }) kit.op(g, { op = "damage", n = 500, who = "me" }) end }
end)

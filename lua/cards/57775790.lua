-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(57775790, "Fabled Realm's Revival", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Your opponent cannot activate cards or effects when you Synchro Summon a \"Fabled\" Synchro Monster.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain" }) end, operation = function(g) kit.op(g, { op = "lock", who = "opponent", kind = "all", dur = "end_turn" }) end }
  c:ignition{ range = { "monster" }, description = "Draw 1 card.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "fabled" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

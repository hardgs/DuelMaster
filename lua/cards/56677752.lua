-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(56677752, "Performapal Odd-Eyes Butler", function(c)
  c:ignition{ range = { "spell" }, description = "and if you do, negate the attack, then you can gain LP equal to that Pendulum Monster's ATK.", operation = function(g) kit.op(g, { op = "negateAttack" }) end }
  c:ignition{ range = { "hand" }, description = "Special Summon this card", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "hand" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", names = { "performapal" }, exclude = "performapal odd-eyes butler" } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:ignition{ range = { "monster" }, description = "You can place this card in your Pendulum Zone.", operation = function(g) kit.op(g, { op = "pendulumSet", sel = { t = "self" } }) end }
end)

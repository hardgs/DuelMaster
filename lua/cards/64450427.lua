-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(64450427, "Performapal Whim Witch", function(c)
  c:ignition{ range = { "spell" }, description = "You can Special Summon this card from your Pendulum Zone.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "control", who = "opponent", filter = { where = "extra", who = "me", kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

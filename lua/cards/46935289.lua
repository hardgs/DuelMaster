-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(46935289, "Herald of Mirage Lights", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "negate the activation", condition = function(g) return kit.check_cond(g, { t = "chain", kind = "spell" }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:ignition{ range = { "monster" }, description = "You can add up to 2 Ritual Monsters and/or Ritual Spells with different names from your GY to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", isRitual = true, exclude = "gy" }, n = { min = 0, max = 2 } }, reveal = true }) end }
end)

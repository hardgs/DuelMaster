-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(24882256, "Fire Phoenix @Ignister", function(c)
  c:ignition{ range = { "monster" }, description = "and if you do, your opponent takes no battle damage from that battle.", operation = function(g) kit.op(g, { op = "noBattleDamage", who = "opponent" }) end }
  c:ignition{ range = { "monster" }, description = "You can destroy 1 monster your opponent controls.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { where = "field", who = "opponent", kind = "monster" }, n = { min = 1, max = 1 } } }) end }
  c:ignition{ range = { "grave" }, description = "You can Special Summon this card from your GY.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

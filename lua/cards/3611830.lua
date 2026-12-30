-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(3611830, "Endymion, the Mighty Master of Magic", function(c)
  c:ignition{ range = { "spell" }, description = "Special Summon this card from the Pendulum Zone, then count the number of cards you control that can have a Spell Counter", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:quick{ range = { "monster" }, speed = 2, description = "and if you do, negate the activation, and if you do that, destroy it.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", kind = "spell" }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
  c:ignition{ range = { "monster" }, description = "You can add 1 Normal Spell from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(57523313, "Melffy Fenny", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can return this card to the hand", condition = function(g) return kit.check_cond(g, { t = "chain" }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
  c:ignition{ range = { "monster" }, description = "you can Special Summon 1 Beast monster from your hand, except \"Melffy Fenny\".", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Beast", names = { "melffy fenny" }, exclude = "melffy fenny" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card from your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

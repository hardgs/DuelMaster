-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(3129133, "Delta of Invitation", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can Special Summon 1 \"Delta Token\" (Zombie/DARK/Level 5/ATK 0/DEF 0).", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "both", where = "deck", filter = { where = "field", who = "both", kind = "monster", attribute = "DARK", names = { "delta token" }, level = 5, atk = 0, isToken = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:activate{ range = { "hand" }, description = "You can add this card to your hand.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)

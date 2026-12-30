-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(37405032, "Trickstar Aqua Angel", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card from your hand or GY.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", names = { "trickstar" } }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can look at all cards in your opponent's hand and all Set cards they control.", limit = { count = 1, per = "duel", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "revealHand", who = "opponent" }) end }
end)

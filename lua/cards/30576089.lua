-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(30576089, "Blue-Eyes Jet Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card from the GY (if it was there when the card was destroyed) or hand (even if not).", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "return it to the hand.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "any" } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)

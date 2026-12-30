-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(2333466, "Gandora-G the Dragon of Destruction", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card from your hand.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "any", names = { "shining sarcophagus" } }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can pay half your LP;", cost = function(g) if kit.pay(g, { op = "payLpHalf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)

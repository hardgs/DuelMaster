-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(76133574, "Zep, Ruby of the Ghoti", function(c)
  c:ignition{ range = { "monster" }, description = "You can banish this card from your hand", cost = function(g) if kit.pay(g, { op = "banishSelf", from = "hand" }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", race = "Fish" } }) end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
  c:quick{ range = { "monster" }, description = "You can Special Summon it.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)

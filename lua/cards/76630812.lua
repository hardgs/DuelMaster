-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(76630812, "Graceful & Skull Dice", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can banish this card", cost = function(g) if kit.pay(g, { op = "banishSelf", from = "any" }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

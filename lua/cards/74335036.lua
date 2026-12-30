-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(74335036, "Fusion Substitute", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can banish this card from your GY", cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", isFusion = true } }) end, operation = function(g) kit.op(g, { op = "toExtra", sel = { t = "target" } }) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)

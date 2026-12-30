-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(17751597, "Branded Retribution", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "and if you do, negate the activation, and if you do that, destroy that card.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
  c:activate{ description = "You can banish this card from your GY", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "branded" }, exclude = "branded retribution" } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)

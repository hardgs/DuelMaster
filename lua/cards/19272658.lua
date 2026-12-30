-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(19272658, "Xyz Bento", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "You can banish this card from your GY", condition = function(g) return kit.check_cond(g, { t = "event", event = "sent_to_grave", who = "opponent" }) end, cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "extra", who = "both", filter = { where = "extra", who = "both", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "changePos", sel = { t = "target" }, pos = "toggle" }) end }
end)

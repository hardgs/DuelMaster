-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(100465011, "Zero Gate of the Void", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "You can banish this card from your GY;", cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "negateAttack" }) end }
  c:trigger{ range = { "spell" }, description = "take 4000 damage.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "left_field" } }) end, mandatory = true, event = "left_field", operation = function(g) kit.op(g, { op = "damage", n = 4000, who = "me" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(18444902, "Tatakawa Knight", function(c)
  c:trigger{ range = { "grave" }, description = "You can send this card from your hand to the Graveyard;", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "destroyed" }) end, event = "destroyed", cost = function(g) if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "damage", n = 1500, who = "opponent" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(20579538, "Sylvan Princessprout", function(c)
  c:ignition{ range = { "monster" }, description = "You can Tribute this card;", cost = function(g) if kit.pay(g, { op = "tributeSelf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
  c:trigger{ range = { "grave" }, description = "Special Summon this card from the Graveyard, and if you do, it becomes that Level.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "sent_to_grave" }, reason = "effect" }) end, event = "sent_to_grave", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)

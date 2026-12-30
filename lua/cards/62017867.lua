-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(62017867, "Superheavy Samurai Gigagloves", function(c)
  c:trigger{ range = { "monster" }, description = "You can banish this card from your Graveyard;", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "attack_declared", who = "opponent" }) end, event = "attack_declared", cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
end)

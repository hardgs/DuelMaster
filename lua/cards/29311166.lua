-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(29311166, "Assault Wyvern", function(c)
  c:trigger{ range = { "grave" }, description = "You can Tribute this card;", condition = function(g) return kit.self_ok(g, "by") and kit.check_cond(g, { t = "event", event = "battle_destroyed" }) end, event = "battle_destroyed", cost = function(g) if kit.pay(g, { op = "tributeSelf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Dragon", names = { "assault wyvern" }, exclude = "assault wyvern" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

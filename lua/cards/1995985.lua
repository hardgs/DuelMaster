-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(1995985, "Silent Swordsman LV3", function(c)
  c:ignition{ range = { "monster" }, description = "You can send this face-up card to the Graveyard;", condition = function(g) return kit.check_cond(g, { t = "phase", phase = "standby", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "standby", who = "me" }) end, cost = function(g) if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "silent swordsman lv5" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

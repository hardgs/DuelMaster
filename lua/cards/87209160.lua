-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(87209160, "Tri-Brigade Fraktall", function(c)
  c:ignition{ range = { "monster" }, description = "You can send this card from your hand or field to the GY;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", race = "Beast", isLink = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

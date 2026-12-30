-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(67127799, "Rokket Caliber", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card (from your hand) to your zone a DARK Link Monster points to.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can Tribute this card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "tributeSelf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Machine", attribute = "DARK", names = { "rokket caliber" }, exclude = "rokket caliber" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

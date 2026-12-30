-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(62782218, "Skull Conductor", function(c)
  c:ignition{ range = { "monster" }, description = "You can send this card from your hand to the Graveyard;", condition = function(g) return kit.check_cond(g, { t = "selfOnField" }) end, cost = function(g) if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Zombie" }, n = { min = 0, max = 2 } }, pos = "attack" }) end }
end)

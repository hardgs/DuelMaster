-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(3837261, "Dragonic Warrior", function(c)
  c:ignition{ range = { "monster" }, description = "You can discard 1 card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "discard", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Dragon", names = { "dragonic warrior" }, exclude = "dragonic warrior", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

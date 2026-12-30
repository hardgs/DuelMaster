-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(6022371, "Water Dragon Cluster", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can Tribute this card;", cost = function(g) if kit.pay(g, { op = "tributeSelf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", pos = "defense", attribute = "WATER", names = { "water dragon" } }, n = { min = 2, max = 2 } }, pos = "attack" }) end }
end)

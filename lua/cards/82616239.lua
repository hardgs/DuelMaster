-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(82616239, "Light Water Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "You can banish this card you control;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "banishSelf", from = "field" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", pos = "defense", race = "Dinosaur", attribute = "WIND", exclude = "dinosaur or sea serpent monsters", levelMax = 5 }, n = { min = 3, max = 3 } }, pos = "attack" }) end }
end)

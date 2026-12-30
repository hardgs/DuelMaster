-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(72549351, "Dragonic Tactics", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Tribute 2 Dragon monsters;", cost = function(g) if kit.pay(g, { op = "tribute", n = 2, filter = { where = "field", who = "both", kind = "monster", race = "Dragon" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Dragon", level = 8 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

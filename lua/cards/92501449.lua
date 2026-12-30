-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(92501449, "Primite Roar", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Pay 2000 LP, then declare 1 Normal Monster Card name;", cost = function(g) if kit.pay(g, { op = "payLp", n = 2000 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", pos = "defense", isNormal = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

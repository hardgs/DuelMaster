-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(20477370, "Rikka Sacred Queen Strenna", function(c)
  c:ignition{ range = { "monster" }, description = "You can detach 2 materials from this card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "detach", n = 2 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", pos = "defense", race = "Plant", names = { "rikka sacred queen strenna" }, exclude = "rikka sacred queen strenna", isXyz = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(84482694, "Charged-Up Heraldry", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Tribute 1 monster;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", pos = "defense", race = "Psychic", names = { "heraldic beast" }, exclude = "psychic or machine monsters" }, n = { min = 2, max = 2 } }, pos = "defense" }) end }
end)

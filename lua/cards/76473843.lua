-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(76473843, "Majesty's Pegasus", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can Tribute 1 WIND Spellcaster-Type monster;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster", race = "Spellcaster", attribute = "WIND" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "majespecter" }, levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(42956963, "Nightmare Archfiends", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Tribute 1 monster;", cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "opponent", where = "deck", filter = { where = "field", who = "opponent", kind = "monster", pos = "attack", attribute = "DARK", names = { "nightmare archfiend tokens" }, level = 6, atk = 2000, isToken = true }, n = { min = 3, max = 3 } }, pos = "attack" }) end }
end)

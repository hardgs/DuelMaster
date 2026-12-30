-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(89743495, "Mathmech Division", function(c)
  c:ignition{ range = { "monster" }, description = "You can Tribute 1 Cyberse monster you control in the Extra Monster Zone;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster", race = "Cyberse" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Cyberse", level = 4 }, n = { min = 0, max = 1 } }, pos = "attack" }) end }
end)

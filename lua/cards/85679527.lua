-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(85679527, "Cosmo Brain", function(c)
  c:ignition{ range = { "monster" }, description = "You can Tribute 1 Effect Monster;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", isNormal = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(90814668, "Tyrant Farm", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Tribute 1 Effect Monster;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", isEffect = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

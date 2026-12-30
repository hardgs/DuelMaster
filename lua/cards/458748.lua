-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(458748, "The Book of the Law", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Tribute 1 \"Invoked\" monster;", cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster", names = { "invoked" } } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "invoked" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

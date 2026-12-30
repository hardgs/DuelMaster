-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(100000101, "Ojamandala", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Pay 1000 Life Points.", cost = function(g) if kit.pay(g, { op = "payLp", n = 1000 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "ojama green" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(31434645, "Cursed Eldland", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can pay 800 LP;", cost = function(g) if kit.pay(g, { op = "payLp", n = 800 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "eldlich" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

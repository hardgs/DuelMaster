-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(62517849, "Number 39: Utopia Double", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can detach 1 material from this card;", cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", faceUp = true, names = { "double or nothing!" }, exclude = "number 39: utopia double", isXyz = true }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)

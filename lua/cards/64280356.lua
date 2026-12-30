-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(64280356, "Kozmo Tincan", function(c)
  c:quick{ range = { "monster" }, description = "You can banish this card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "banishSelf", from = "any" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "kozmo" }, levelMin = 2 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)

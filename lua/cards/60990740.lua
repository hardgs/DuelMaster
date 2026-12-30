-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(60990740, "Absolute King Back Jack", function(c)
  c:quick{ range = { "monster" }, description = "You can banish this card from the GY;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
end)

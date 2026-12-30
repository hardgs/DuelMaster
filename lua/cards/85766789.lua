-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(85766789, "Crystal Boon", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "You can banish this card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "banishSelf", from = "any" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
end)

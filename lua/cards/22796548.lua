-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(22796548, "Archfiend's Oath", function(c)
  c:ignition{ range = { "monster" }, description = "You can pay 500 Life Points, then declare 1 card name;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "payLp", n = 500 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
end)

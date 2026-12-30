-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(98147766, "Genetic Woman", function(c)
  c:ignition{ range = { "monster" }, description = "you can pay 1000 Life Points and select 1 of your removed from play Psychic-Type monsters.", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "payLp", n = 1000 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)

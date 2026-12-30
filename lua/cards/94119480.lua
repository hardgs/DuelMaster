-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(94119480, "Adreus, Keeper of Armageddon", function(c)
  c:ignition{ range = { "monster" }, description = "You can detach 1 Xyz Material from this card to target 1 face-up card your opponent controls;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

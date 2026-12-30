-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(10300821, "Number C79: Battlin' Boxer General Kaiser", function(c)
  c:ignition{ range = { "monster" }, description = "You can detach 2 materials from this card", cost = function(g) if kit.pay(g, { op = "detach", n = 2 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "event" }, approx = true }) end }
end)

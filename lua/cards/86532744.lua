-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(86532744, "Number S39: Utopia Prime", function(c)
  c:ignition{ range = { "monster" }, description = "You can detach 3 Xyz Materials from this card and pay LP so that you only have 10 left;", cost = function(g) if kit.pay(g, { op = "detach", n = 3 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)

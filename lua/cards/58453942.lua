-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(58453942, "Psychic Snail", function(c)
  c:ignition{ range = { "monster" }, description = "You can pay 800 Life Points and select 1 other face-up Psychic-Type monster you control.", cost = function(g) if kit.pay(g, { op = "payLp", n = 800 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "cannot_attack", dur = "permanent" }) end }
end)

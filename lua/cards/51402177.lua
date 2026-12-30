-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(51402177, "Sphinx Teleia", function(c)
  c:ignition{ range = { "monster" }, description = "You can pay 500 Life Points to Special Summon this card when \"Pyramid of Light\" is on the field.", cost = function(g) if kit.pay(g, { op = "payLp", n = 500 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "cannot_attack", dur = "permanent" }) end }
end)

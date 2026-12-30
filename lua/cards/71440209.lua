-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(71440209, "Dark Magic Talisman", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate that effect, and if you do, for the rest of this turn", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "negated_effects", dur = "end_turn" }) end }
  c:activate{ description = "You can pay 2500 LP;", cost = function(g) if kit.pay(g, { op = "payLp", n = 2500 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "noop" }) end }
end)

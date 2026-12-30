-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(42562690, "Performapal Skeeter Skimmer", function(c)
  c:ignition{ range = { "monster" }, description = "and if you do, negate that attack.", operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)

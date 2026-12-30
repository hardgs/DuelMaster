-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(36708764, "Roulette Spider", function(c)
  c:ignition{ range = { "monster" }, description = "Halve your LP.", operation = function(g) kit.op(g, { op = "halveLp", who = "me" }) end }
  c:ignition{ range = { "monster" }, description = "Negate the attack", operation = function(g) kit.op(g, { op = "negateAttack" }) end }
  c:ignition{ range = { "monster" }, description = "Destroy that opponent's monster.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)

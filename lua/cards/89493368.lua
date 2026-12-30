-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(89493368, "Summon Reactor SK", function(c)
  c:ignition{ range = { "monster" }, description = "inflict 800 damage to your opponent.", operation = function(g) kit.op(g, { op = "damage", n = 800, who = "opponent" }) end }
  c:ignition{ range = { "monster" }, description = "you can negate the attack of 1 monster your opponent controls.", operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)

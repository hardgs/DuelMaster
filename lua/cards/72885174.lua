-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(72885174, "Slip of Fortune", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the attack and remove from play the attack target monster until the next Standby Phase.", operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)

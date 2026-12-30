-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(54512827, "Ghostrick Lantern", function(c)
  c:ignition{ range = { "monster" }, description = "You can change this card to face-down Defense Position.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "changePos", sel = { t = "self" }, pos = "facedown" }) end }
  c:ignition{ range = { "monster" }, description = "You can negate the attack, and if you do, Special Summon this card from your hand in face-down Defense Position.", operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)
